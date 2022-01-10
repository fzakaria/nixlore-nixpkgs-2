From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maubot: init at 0.4.1
Date: Mon, 10 Jan 2022 15:45:19 +0000
Message-ID: <154261.rc781308930@nixpkgs.nixlore.dev>
In-Reply-To: <154261.rc781238809@nixpkgs.nixlore.dev>
References: <154261@nixpkgs.nixlore.dev> <154261.rc781238809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154261#discussion_r781308930
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/maubot/default.nix b/pkgs/tools/networking/maubot/default.nix
> @@ -0,0 +1,72 @@
> +{ lib
> +, python3
> +}:
> +let python = python3.override {

One argument per line makes for nicer diffs (and by extension merges), so I will mark this suggestion as resolved.
