From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emote: 2.0.0 -> 3.0.3
Date: Mon, 08 Nov 2021 14:21:57 +0000
Message-ID: <145055.rc744769662@nixpkgs.nixlore.dev>
In-Reply-To: <145055.patch.59f7048a542c@nixpkgs.nixlore.dev>
References: <145055@nixpkgs.nixlore.dev> <145055.patch.59f7048a542c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145055#discussion_r744769662
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/emote/default.nix b/pkgs/tools/inputmethods/emote/default.nix
> @@ -2,18 +2,20 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "kYXFD6VBnuEZ0ZMsF6ZmN4V0JN83puxRILpNlllVsKQ=";
> +    sha256 = "mqCSl+EGbnL9AfzZT3aa/Y5Rsx433ZmI31BmK3wkaJk=";
>    };
>  
>    postPatch = ''
> -    substituteInPlace setup.py --replace "pygobject==3.36.0" "pygobject"
> +    substituteInPlace setup.py --replace "pygobject==3.36.0" "pygobject" \

```suggestion
    substituteInPlace setup.py \
      --replace "pygobject==3.36.0" "pygobject" \
```
