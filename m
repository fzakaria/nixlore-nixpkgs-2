From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evil-winrm: init at 3.3
Date: Wed, 30 Mar 2022 00:16:53 +0000
Message-ID: <153752.rc838007303@nixpkgs.nixlore.dev>
In-Reply-To: <153752.patch.72898a0f2bc7@nixpkgs.nixlore.dev>
References: <153752@nixpkgs.nixlore.dev> <153752.patch.72898a0f2bc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153752#discussion_r838007303
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/evil-winrm/default.nix b/pkgs/tools/security/evil-winrm/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  src = fetchFromGitHub
> +    {
> +      owner = "Hackplayers";
> +      repo = "evil-winrm";
> +      rev = "v${version}";
> +      sha256 = "sha256-uWhRkq7I/XRWSUpR8lWRhDImE6x0pX9/B3gKhRIhkf8=";
> +    };

```suggestion
  src = fetchFromGitHub {
    owner = "Hackplayers";
    repo = "evil-winrm";
    rev = "v${version}";
    sha256 = "sha256-uWhRkq7I/XRWSUpR8lWRhDImE6x0pX9/B3gKhRIhkf8=";
  };
```
