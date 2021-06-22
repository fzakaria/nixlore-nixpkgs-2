From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-modules: init at 0.5.0
Date: Tue, 22 Jun 2021 00:42:39 +0000
Message-ID: <127692.rc655796340@nixpkgs.nixlore.dev>
In-Reply-To: <127692.rc655677302@nixpkgs.nixlore.dev>
References: <127692@nixpkgs.nixlore.dev> <127692.rc655677302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127692#discussion_r655796340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-modules/default.nix b/pkgs/development/tools/rust/cargo-modules/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  cargoSha256 = "0m5r36p57w4vw2g3hg12s38ay328swjb0qfl381xwb2xqx10g8kx";
> +
> +  meta = with lib; {
> +    description = "A cargo plugin for showing a tree-like overview of a crate's modules";
> +    homepage = "https://github.com/regexident/cargo-modules";
> +    license = with licenses; [ mpl20 ];
> +    maintainers = with maintainers; [ rvarago ];
> +    platforms = [ "x86_64-linux" ];

platforms is more about what hydra is going to build than what the maintainer supports. If we know something is really not working and upstream does not support it we can restrict it.
