From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: add optional libva and vulkan support
Date: Fri, 12 Mar 2021 10:26:49 +0000
Message-ID: <116007.c797394802@nixpkgs.nixlore.dev>
In-Reply-To: <116007@nixpkgs.nixlore.dev>
References: <116007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116007#issuecomment-797394802
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is great news. I enabled `libva` and waiting for this PR to get merged.
```
hardware.opengl.extraPackages = [ pkgs.intel-media-driver ];
environment.sessionVariables."LIBVA_DRIVER_NAME" = "iHD";
```

I presume `chrome://flags/#enable-accelerated-video-decode` must be enabled to have hardware decoding.
