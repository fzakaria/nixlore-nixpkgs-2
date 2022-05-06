From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cidrgrep: Init at unstable-2020-11-17
Date: Fri, 06 May 2022 22:16:20 +0000
Message-ID: <171868.rc867245418@nixpkgs.nixlore.dev>
In-Reply-To: <171868.patch.11af4a331fa7@nixpkgs.nixlore.dev>
References: <171868@nixpkgs.nixlore.dev> <171868.patch.11af4a331fa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171868#discussion_r867245418
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/cidrgrep/default.nix b/pkgs/tools/text/cidrgrep/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  vendorSha256 = "sha256:0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
> +
> +  postInstall = ''
> +    mv $out/bin/cmd $out/bin/cidrgrep
> +  '';
> +
> +  meta = {
> +    description = "Like grep but for IPv4 CIDRs";

:cry:
