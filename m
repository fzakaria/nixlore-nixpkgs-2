From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blockbook: 0.3.3 -> 0.3.4
Date: Mon, 15 Jun 2020 10:26:41 +0000
Message-ID: <90310.rc440079470@nixpkgs.nixlore.dev>
In-Reply-To: <90310.rc440078190@nixpkgs.nixlore.dev>
References: <90310@nixpkgs.nixlore.dev> <90310.rc440078190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90310#discussion_r440079470
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/blockbook/default.nix b/pkgs/servers/blockbook/default.nix
> @@ -14,14 +14,14 @@
>  
>  buildGoModule rec {
>    pname = "blockbook";
> -  version = "0.3.3";
> +  version = "0.3.4";
>    commit = "b6961ca";

I know this breaks automatic updates, but these should not occur often (1-2 times per year). If it's too much of a hassle, we can drop the `commit` field.

It's used by the application to get a clickable link that leads to upstream:
![image](https://user-images.githubusercontent.com/791309/84647185-61469600-af03-11ea-90ca-ead26d885471.png)

So it's nice, but definitely not essential.
