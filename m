From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap.tinycc-mes: remove unused ln-boot dependency
Date: Mon, 22 May 2023 15:12:28 +0000
Message-ID: <233408.rc1200657338@nixpkgs.nixlore.dev>
In-Reply-To: <233408.patch.d402a52e2680@nixpkgs.nixlore.dev>
References: <233408@nixpkgs.nixlore.dev> <233408.patch.d402a52e2680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233408#discussion_r1200657338
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/ln-boot/ln.c b/pkgs/os-specific/linux/minimal-bootstrap/ln-boot/ln.c
> @@ -8,7 +8,7 @@ int main(int argc, char** argv)
>    if (argc != 4 || strcmp(argv[1], "-s")) {
>      fputs("Usage: ", stdout);
>      fputs(argv[0], stdout);
> -    fputs("ln -s TARGET LINK_NAME\n", stdout);
> +    fputs(" -s TARGET LINK_NAME\n", stdout);

nice, yeah I ran into an error message that was a bit confusing due to this.
