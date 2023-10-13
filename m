From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] puredata: upgrade to 0.54-0 and enable darwin
Date: Fri, 13 Oct 2023 23:31:31 +0000
Message-ID: <230569.rc1358956941@nixpkgs.nixlore.dev>
In-Reply-To: <230569.patch.6e8611a7bc9f@nixpkgs.nixlore.dev>
References: <230569@nixpkgs.nixlore.dev> <230569.patch.6e8611a7bc9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230569#discussion_r1358956941
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pd-plugins/cyclone/default.nix b/pkgs/applications/audio/pd-plugins/cyclone/default.nix
> @@ -2,13 +2,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "porres";
>      repo = "pd-cyclone";
> -    rev = "cyclone${version}";
> -    sha256 = "192jrq3bdsv626js1ymq10gwp9wwcszjs63ys6ap9ig8xdkbhr3q";
> +    rev = "7c470fb03db66057a2198843b635ac3f1abde84d";
> +    sha256 = "ixfnmeoRzV0qEOOIxCV1361t3d59fwxjHWhz9uXQ2ps=";

```suggestion
    hash = "sha256-ixfnmeoRzV0qEOOIxCV1361t3d59fwxjHWhz9uXQ2ps=";
```
