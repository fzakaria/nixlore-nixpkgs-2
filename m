From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-nine-standalone: init at 0.9
Date: Tue, 11 Apr 2023 22:56:53 +0000
Message-ID: <220853.rc1163407017@nixpkgs.nixlore.dev>
In-Reply-To: <220853.patch.95d7e8ce595f@nixpkgs.nixlore.dev>
References: <220853@nixpkgs.nixlore.dev> <220853.patch.95d7e8ce595f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220853#discussion_r1163407017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine-nine-standalone/nine.nix b/pkgs/applications/emulators/wine-nine-standalone/nine.nix
> @@ -0,0 +1,56 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "wine-nine-standalone";
> +  version = "0.10-unstable";
> +
> +  src = fetchFromGitHub {
> +    owner = "iXit";
> +    repo = pname;
> +    #rev = "v${version}"

```suggestion
```
