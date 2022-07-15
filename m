From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darkman: init at 1.3.1
Date: Fri, 15 Jul 2022 00:22:32 +0000
Message-ID: <181164.rc921709400@nixpkgs.nixlore.dev>
In-Reply-To: <181164.patch.f8f58a16dbfe@nixpkgs.nixlore.dev>
References: <181164@nixpkgs.nixlore.dev> <181164.patch.f8f58a16dbfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181164#discussion_r921709400
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/darkman/default.nix b/pkgs/applications/misc/darkman/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    owner = "WhyNotHugo";
> +    repo = "darkman";
> +    rev = "v${version}";
> +    sha256 = "09iwc9cwwc88c6yrf6a552nbsnf1w8cnlra9axsar2p0k21v5yl1";
> +  };
> +
> +  vendorSha256 = "09rjqw6v1jaf0mhmycw9mcay9q0y1fya2azj8216gdgkl48ics08";
> +

```suggestion

  nativeBuildInputs = [ scdoc ];
```
