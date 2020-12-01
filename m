From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Tue, 01 Dec 2020 19:31:58 +0000
Message-ID: <93365.rc533668814@nixpkgs.nixlore.dev>
In-Reply-To: <93365.rc533635105@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.rc533635105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r533668814
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/spacevim/init.nix b/pkgs/applications/editors/spacevim/init.nix
> @@ -0,0 +1,44 @@
> +{

This PR has seen so many revisions :(
A long revision early ago just used the TOML configuration as defined by spacevim itself.

The TOML configuration is listed in their documentation https://spacevim.org/quick-start-guide/#configuration
The Nix expression should be a 1:1 mapping of it.
