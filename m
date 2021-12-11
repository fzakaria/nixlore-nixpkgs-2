From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colima: init at 0.2.2
Date: Sat, 11 Dec 2021 18:01:08 +0000
Message-ID: <150282.rc767178356@nixpkgs.nixlore.dev>
In-Reply-To: <150282.patch.c6a47ceb9254@nixpkgs.nixlore.dev>
References: <150282@nixpkgs.nixlore.dev> <150282.patch.c6a47ceb9254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150282#discussion_r767178356
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "abiosoft";
> +    repo = "${pname}";
> +    rev = "v${version}";
> +    sha256 = "sha256-vWNkYsT2XF+oMOQ3pb1+/a207js8B+EmVanRQrYE/2A=";
> +  };
> +
> +  nativeBuildInputs = [ go installShellFiles makeWrapper ];

```suggestion
  nativeBuildInputs = [ installShellFiles makeWrapper ];
```
