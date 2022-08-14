From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dodo: init at 2022-08-13
Date: Sun, 14 Aug 2022 00:11:08 +0000
Message-ID: <186415.rc945210830@nixpkgs.nixlore.dev>
In-Reply-To: <186415.patch.3bd93002e2ec@nixpkgs.nixlore.dev>
References: <186415@nixpkgs.nixlore.dev> <186415.patch.3bd93002e2ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186415#discussion_r945210830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/dodo/default.nix b/pkgs/applications/networking/mailreaders/dodo/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "dodo";
> +  version = "2022-08-13";
> +  format = "pyproject";
> +
> +  src = pkgs.fetchFromGitHub {
> +    repo = pname;
> +    owner = "akissinger";
> +    rev = "b377e05ab507c7bec427e3bac0c35b68bd67d9fc";

```suggestion
  src = fetchFromGitHub {
    owner = "akissinger";
    repo = "dodo";
    rev = "b377e05ab507c7bec427e3bac0c35b68bd67d9fc";
```
