From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Noise repellent : 0.1.5 -> 0.2.1
Date: Mon, 25 Apr 2022 23:56:23 +0000
Message-ID: <170316.rc858111181@nixpkgs.nixlore.dev>
In-Reply-To: <170316.patch.527f83f0e08e@nixpkgs.nixlore.dev>
References: <170316@nixpkgs.nixlore.dev> <170316.patch.527f83f0e08e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170316#discussion_r858111181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/noise-repellent/default.nix b/pkgs/applications/audio/noise-repellent/default.nix
> @@ -1,22 +1,25 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "lucianodato";
>      repo = pname;
> -    rev = version;
> -    sha256 = "0hb89x9i2knzan46q4nwscf5zmnb2nwf4w13xl2c0y1mx1ls1mwl";
> +    rev = "v${version}";
> +    sha256 = "sha256-hMNVzhJZFGFeu5aygLkfq495O0zpaIk41ddzejvDITE=";
>      fetchSubmodules = true;

```suggestion
```
has not submodules
