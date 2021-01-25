From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindfs: 1.14.8 -> 1.14.9
Date: Mon, 25 Jan 2021 11:35:56 +0000
Message-ID: <110727.rc563656434@nixpkgs.nixlore.dev>
In-Reply-To: <110727.rc563416365@nixpkgs.nixlore.dev>
References: <110727@nixpkgs.nixlore.dev> <110727.rc563416365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110727#discussion_r563656434
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bindfs/default.nix b/pkgs/tools/filesystems/bindfs/default.nix
> @@ -1,12 +1,12 @@
> [...]
>  
>    src = fetchurl {
>      url    = "https://bindfs.org/downloads/${pname}-${version}.tar.gz";
> -    sha256 = "15y4brlcrqhxl6z73785m0dr1vp2q3wc6xss08x9jjr0apzmmjp5";
> +    sha256 = "0fnij365dn4ihkpfc92x63inxxwpminzffyj55krp1w02canpl5n";
>    };
>  
>    dontStrip = true;

Not sure. It's been like that from the start. Seems to work fine without it, though, so I'll remove it.
