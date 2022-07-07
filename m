From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixpacks: init at 0.1.7
Date: Thu, 07 Jul 2022 20:45:34 +0000
Message-ID: <179932.rc916267498@nixpkgs.nixlore.dev>
In-Reply-To: <179932.patch.9397747a369f@nixpkgs.nixlore.dev>
References: <179932@nixpkgs.nixlore.dev> <179932.patch.9397747a369f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179932#discussion_r916267498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nixpacks/default.nix b/pkgs/applications/virtualization/nixpacks/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "nixpacks";
> +  version = "0.1.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "railwayapp";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "UxdK2e5VYcOEYdZn0oGRFIVGiwnPixiZ3rOnqJDSQO8=";

```suggestion
    sha256 = "sha256-UxdK2e5VYcOEYdZn0oGRFIVGiwnPixiZ3rOnqJDSQO8=";
```
