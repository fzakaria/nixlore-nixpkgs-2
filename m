From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] realmd: init
Date: Sat, 25 Nov 2023 17:54:31 +0000
Message-ID: <181145.rc1405187219@nixpkgs.nixlore.dev>
In-Reply-To: <181145.patch.36cdbc2ce36c@nixpkgs.nixlore.dev>
References: <181145@nixpkgs.nixlore.dev> <181145.patch.36cdbc2ce36c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181145#discussion_r1405187219
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/realmd/default.nix b/pkgs/os-specific/linux/realmd/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  version = "0.17.0";
> +
> +  srcs = fetchFromGitLab {
> +    domain = "gitlab.freedesktop.org";
> +    owner = pname;
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1c6q2a86kk2f1akzc36nh52hfwsmmc0mbp6ayyjxj4zsyk9zx5bf";

```suggestion
  version = "0.17.1";

  srcs = fetchFromGitLab {
    domain = "gitlab.freedesktop.org";
    owner = pname;
    repo = pname;
    rev = version;
    hash = "sha256-lmNlrXOOUSDk/8H/ge0IRA64bnau9nYUIkW6OyVxbBg=";
```

Looks like the latest released version is 0.17.1
