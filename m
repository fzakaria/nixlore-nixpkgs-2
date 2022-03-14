From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] treewide: fetchFromGitHub
Date: Mon, 14 Mar 2022 17:52:35 +0000
Message-ID: <163582.rc826230725@nixpkgs.nixlore.dev>
In-Reply-To: <163582.patch.2dfbdb27d5ff@nixpkgs.nixlore.dev>
References: <163582@nixpkgs.nixlore.dev> <163582.patch.2dfbdb27d5ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163582#discussion_r826230725
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/codesearch/default.nix b/pkgs/tools/text/codesearch/default.nix
> @@ -1,24 +1,22 @@
> [...]
> -  src = fetchgit {
> -    inherit rev;
> -    url = "https://github.com/google/codesearch";
> -    sha256 = "12bv3yz0l3bmsxbasfgv7scm9j719ch6pmlspv4bd4ix7wjpyhny";
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "codesearch";
> +    rev = "a45d81b686e85d01f2838439deaf72126ccd5a96";

```suggestion
    rev = "v${version}";
```
