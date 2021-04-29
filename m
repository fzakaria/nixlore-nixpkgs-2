From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-watch: from 7.6.1 to 7.8.0 + fix builds
Date: Thu, 29 Apr 2021 23:54:21 +0000
Message-ID: <120953.rc623498796@nixpkgs.nixlore.dev>
In-Reply-To: <120953.patch.4004a246c016@nixpkgs.nixlore.dev>
References: <120953@nixpkgs.nixlore.dev> <120953.patch.4004a246c016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120953#discussion_r623498796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-watch/default.nix b/pkgs/development/tools/rust/cargo-watch/default.nix
> @@ -1,19 +1,22 @@
> [...]
> +  version = "7.7.1";
>  
>    src = fetchFromGitHub {
>      owner = "passcod";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-vjX8xfwv/DOogji+OQCB9l5ebGBNoLW722TGpZ5Wg80=";
> +    sha256 = "sha256:188a52lkd1qqpd71lrlw32yb97k3b337qzkswcp6wb4z3xbmylr8";

```suggestion
    sha256 = "188a52lkd1qqpd71lrlw32yb97k3b337qzkswcp6wb4z3xbmylr8";
```
