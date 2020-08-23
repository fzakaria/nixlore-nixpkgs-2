From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdragon: Init at 1.1.1
Date: Sun, 23 Aug 2020 17:45:12 +0000
Message-ID: <95925.rc475246114@nixpkgs.nixlore.dev>
In-Reply-To: <95925.patch.8f729e53bc09@nixpkgs.nixlore.dev>
References: <95925@nixpkgs.nixlore.dev> <95925.patch.8f729e53bc09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95925#discussion_r475246114
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xdragon/default.nix b/pkgs/applications/misc/xdragon/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "xdragon";
> +  version = "1.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "mwh";
> +    repo = "dragon";
> +    rev = "v${version}";
> +    sha256 = "sha256-Kq/wiqj9I6W6BnX24Ar7Y4v7PAaXaXEwl80dANL4/zk=";

I think the convention is to still use base32 hashes:
```
$ nix to-base32 sha256-Kq/wiqj9I6W6BnX24Ar7Y4v7PAaXaXEwl80dANL4/zk=
0fgzz39007fdjwq72scp0qygp2v3zc5f1xkm0sxaa8zxm25g1bra
```
