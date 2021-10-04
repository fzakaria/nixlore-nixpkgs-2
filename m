From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_cmake-language-server:_0.1.2_=E2=86=92_0.1.3?=
Date: Mon, 04 Oct 2021 11:51:24 +0000
Message-ID: <140440.rc721288211@nixpkgs.nixlore.dev>
In-Reply-To: <140440.patch.ec5455fc2311@nixpkgs.nixlore.dev>
References: <140440@nixpkgs.nixlore.dev> <140440.patch.ec5455fc2311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140440#discussion_r721288211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cmake-language-server/default.nix b/pkgs/development/tools/cmake-language-server/default.nix
> @@ -1,46 +1,41 @@
> [...]
>    format = "pyproject";
>  
>    src = fetchFromGitHub {
>      owner = "regen100";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "0vz7bjxkk0phjhz3h9kj6yr7wnk3g7lqmkqraa0kw12mzcfck837";
> +    hash = "sha256-eZBnygEYjLzk29tvLGg1JdhCECc5x2MewHRSChMuCjo=";

```suggestion
    sha256  = "sha256-eZBnygEYjLzk29tvLGg1JdhCECc5x2MewHRSChMuCjo=";
```
just stick to sha256 for now. It makes future updates easier and just works with everything.
