From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradience: init at 0.4.1
Date: Sun, 09 Apr 2023 01:22:49 +0000
Message-ID: <189542.rc1161177545@nixpkgs.nixlore.dev>
In-Reply-To: <189542.patch.a14f65e9c2fb@nixpkgs.nixlore.dev>
References: <189542@nixpkgs.nixlore.dev> <189542.patch.a14f65e9c2fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189542#discussion_r1161177545
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gradience/default.nix b/pkgs/applications/misc/gradience/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "GradienceTeam";
> +    repo = "Gradience";
> +
> +    # See https://github.com/GradienceTeam/Gradience/releases/tag/0.4.1-patch1
> +    rev = "0.4.1-patch1";
> +

```suggestion
    # See https://github.com/GradienceTeam/Gradience/releases/tag/0.4.1-patch1
    rev = "0.4.1-patch1";
```
