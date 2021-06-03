From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS + Steam discussion thread
Date: Thu, 03 Jun 2021 00:39:41 +0000
Message-ID: <108598.c853473098@nixpkgs.nixlore.dev>
In-Reply-To: <108598@nixpkgs.nixlore.dev>
References: <108598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108598#issuecomment-853473098
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The presence of

```
MESA-INTEL: warning: Performance support disabled, consider sysctl dev.i915.perf_stream_paranoid=0

WARNING: lavapipe is not a conformant vulkan implementation, testing use only.
MESA-INTEL: warning: Performance support disabled, consider sysctl dev.i915.perf_stream_paranoid=0

WARNING: lavapipe is not a conformant vulkan implementation, testing use only.
```

(However these are emitted by Steam, before I click the Play button to launch of the `dota2` binary.)

In the output makes me suspicious that in my hybrid Intel+Nvidia laptop, on 21.05 it tries to use software Vulkan via Mesa somehow instead of Nvidia.

I also found this thread from May, which suggests something in that direction: https://forum.garudalinux.org/t/most-vulkan-applications-broken-due-to-llvmpipe/8599

Is there a way I can force Vulkan to consider Nvidia only?
