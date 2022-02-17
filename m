From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wine64: improve Darwin support
Date: Thu, 17 Feb 2022 15:04:26 +0000
Message-ID: <160256.c1043045865@nixpkgs.nixlore.dev>
In-Reply-To: <160256@nixpkgs.nixlore.dev>
References: <160256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160256#issuecomment-1043045865
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased and pushed updates to fix the build against master. Since #158534 landed, I also included Vulkan support for Darwin (no DXVK or anything like that yet).

Here’s a shot of the Windows build of vkQuake running under `wine64` on aarch64-darwin.
https://user-images.githubusercontent.com/7413633/154509323-7d1d1d10-3517-425f-8792-ccfa7fec2b66.png
