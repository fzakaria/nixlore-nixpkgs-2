From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add TabNine cli and completion-tabnine vim plugin
Date: Thu, 01 Oct 2020 17:07:30 +0000
Message-ID: <99264.rc498394501@nixpkgs.nixlore.dev>
In-Reply-To: <99264.patch.1a64843a8494@nixpkgs.nixlore.dev>
References: <99264@nixpkgs.nixlore.dev> <99264.patch.1a64843a8494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99264#discussion_r498394501
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tabnine/default.nix b/pkgs/development/tools/tabnine/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "3.1.1";
> +
> +  src = fetchurl {
> +    url = "https://update.tabnine.com/${version}/${target}/TabNine";
> +    sha256 = "w+Ufy4pICfQmseKCeohEQIP0VD6YrkYTEn41HX40Zlw=";
> +  };
> +
> +  phases = [ "installPhase" ];

specifying individual phases is deprecated
```suggestion
  dontBuild = true;
```
