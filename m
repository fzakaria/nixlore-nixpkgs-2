From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2022-02-02 -> nightly-2022-09-26
Date: Mon, 26 Sep 2022 18:15:54 +0000
Message-ID: <192999.c1258428088@nixpkgs.nixlore.dev>
In-Reply-To: <192999@nixpkgs.nixlore.dev>
References: <192999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192999#issuecomment-1258428088
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GovanifY 
> Hey, thanks a lot for the package update, that was something I wanted to do since a bit but didn't had the time to do so yet. `ruffle_desktop` seems to work beautifully but `exporter` seems to get hung up on hardware acceleration:
> 
> ```
> Error: Ruffle requires hardware acceleration, but no compatible graphics device was found supporting Vulkan, DirectX 12, DirectX 11, Metal or Web GPU
> ```

Oops, sorry: All that was needed here was to also wrap `ruffle_exporter` for Vulkan. It should work now.

edit: You're fast :) The whitespace should be fixed as of last push.
