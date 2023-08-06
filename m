From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openobserve: init at 0.6.0
Date: Sun, 06 Aug 2023 12:04:07 +0000
Message-ID: <232891.rc1285208790@nixpkgs.nixlore.dev>
In-Reply-To: <232891.r1564140429@nixpkgs.nixlore.dev>
References: <232891@nixpkgs.nixlore.dev> <232891.r1564140429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232891#discussion_r1285208790
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/zincobserve/default.nix b/pkgs/servers/search/zincobserve/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +in
> +
> +rustPlatform.buildRustPackage {
> +  pname = "zincobserve";
> +  inherit src version;
> +
> +  patches = [
> +    ./build.rs.patch

How about adding a comment on why this patch is needed ?
