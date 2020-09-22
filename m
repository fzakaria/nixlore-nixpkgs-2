From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{segments,clldutils,csvw}: init
Date: Tue, 22 Sep 2020 06:11:18 +0000
Message-ID: <98297.rc492492850@nixpkgs.nixlore.dev>
In-Reply-To: <98297.patch.3ed73ccb2332@nixpkgs.nixlore.dev>
References: <98297@nixpkgs.nixlore.dev> <98297.patch.3ed73ccb2332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98297#discussion_r492492850
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/csvw/default.nix b/pkgs/development/python-modules/csvw/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  version = "1.8.0";
> +  disabled = isPy27;
> +
> +  src = fetchFromGitHub {
> +    owner = "cldf";
> +    repo = "csvw";
> +    rev = "v${version}";
> +    sha256 = "0a6h9cakxhd6i32l83qvqn3vdzlv0x0vjmv8dqwlfawjdrqs7qm9";

```suggestion
    sha256 = "0maxrsiv9i9hkg627hwqyq8g6jg3g8iv8gdqaxz4aysjd9xddydd";
```
```
hash mismatch in fixed-output derivation '/nix/store/z6sjq2icxw2rf0g2iw34q5qkzyi4qdr9-source':
  wanted: sha256:0a6h9cakxhd6i32l83qvqn3vdzlv0x0vjmv8dqwlfawjdrqs7qm9
  got:    sha256:0maxrsiv9i9hkg627hwqyq8g6jg3g8iv8gdqaxz4aysjd9xddydd
```
