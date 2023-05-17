From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klassy: init at 4.3.breeze5.27.5
Date: Wed, 17 May 2023 14:35:49 +0000
Message-ID: <230625.rc1196623651@nixpkgs.nixlore.dev>
In-Reply-To: <230625.r1430857919@nixpkgs.nixlore.dev>
References: <230625@nixpkgs.nixlore.dev> <230625.r1430857919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230625#discussion_r1196623651
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/klassy/default.nix b/pkgs/data/themes/klassy/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +mkDerivation rec {
> +  pname = "klassy";
> +  version = "4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "paulmcauley";
> +    repo = "klassy";
> +    rev = "972edd08184b3a416b166053a1b1a3d042d33d92";

```suggestion
  version = "4.1.breeze5.25.80";

  src = fetchFromGitHub {
    owner = "paulmcauley";
    repo = "klassy";
    rev = version;
```
thats the actual version according to cmake
