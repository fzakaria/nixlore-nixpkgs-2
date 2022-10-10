From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavpack: 5.4.0 -> 5.5.0
Date: Mon, 10 Oct 2022 18:47:46 +0000
Message-ID: <195208.rc991561351@nixpkgs.nixlore.dev>
In-Reply-To: <195208.patch.27738d46f769@nixpkgs.nixlore.dev>
References: <195208@nixpkgs.nixlore.dev> <195208.patch.27738d46f769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195208#discussion_r991561351
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wavpack/default.nix b/pkgs/development/libraries/wavpack/default.nix
> @@ -2,18 +2,20 @@
> [...]
> +  preAutoreconf = "touch config.rpath";
> +
>    src = fetchFromGitHub {
>      owner = "dbry";
>      repo = "WavPack";
>      rev = version;
> -    sha256 = "1b6szk2vmnqnv5w7h8yc1iazjlidlraq1lwjbmc3fi0snbn6qj44";
> +    sha256 = "sha256-4QDtLywu0PT+YsMV26M74bL2P7p4s1tk8ZBQtQcubaU=";

```suggestion
    hash = "sha256-4QDtLywu0PT+YsMV26M74bL2P7p4s1tk8ZBQtQcubaU=";
```
