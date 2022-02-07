From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging-next] wip: gst_all_1.*: fix builds
Date: Mon, 07 Feb 2022 01:18:37 +0000
Message-ID: <158280.rc800264073@nixpkgs.nixlore.dev>
In-Reply-To: <158280.patch.9c5dc152b922@nixpkgs.nixlore.dev>
References: <158280@nixpkgs.nixlore.dev> <158280.patch.9c5dc152b922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158280#discussion_r800264073
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20552,7 +20554,10 @@ with pkgs;
>  
>    websocketpp = callPackage ../development/libraries/websocket++ { };
>  
> -  webrtc-audio-processing = callPackage ../development/libraries/webrtc-audio-processing { };
> +  webrtc-audio-processing_1 = callPackage ../development/libraries/webrtc-audio-processing { };
> +  webrtc-audio-processing_0_3 = callPackage ../development/libraries/webrtc-audio-processing/0.3.nix { };
> +  # bump when majoring of packages have updated

```suggestion
  # bump when majority of packages have updated
```
