From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roundcubePlugins.custom_from: init at 1.6.6
Date: Sat, 03 Dec 2022 08:49:03 +0000
Message-ID: <162716.rc1038751088@nixpkgs.nixlore.dev>
In-Reply-To: <162716.patch.31a9917ad28c@nixpkgs.nixlore.dev>
References: <162716@nixpkgs.nixlore.dev> <162716.patch.31a9917ad28c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162716#discussion_r1038751088
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roundcube/plugins/custom_from/default.nix b/pkgs/servers/roundcube/plugins/custom_from/default.nix
> @@ -0,0 +1,11 @@
> [...]
> +
> +roundcubePlugin rec {
> +  pname = "custom_from";
> +  version = "1.6.6";
> +
> +  src = fetchzip {
> +    url = "https://github.com/r3c/custom_from/archive/refs/tags/${version}.zip";
> +    sha256 = "0bakmv07chc26wid0334cpkf5gi7sxpbahrqjd71dl4qap01iws2";

nit
```suggestion
    hash = "sha256-QvMYwFWY0BZOkzhDtW7XJ77i5mVkDNAiN4JBdsCuUy0=";
```
