From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maubot: init at 0.4.1
Date: Mon, 10 Jan 2022 16:58:54 +0000
Message-ID: <154261.rc781376481@nixpkgs.nixlore.dev>
In-Reply-To: <154261.rc781238809@nixpkgs.nixlore.dev>
References: <154261@nixpkgs.nixlore.dev> <154261.rc781238809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154261#discussion_r781376481
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/maubot/default.nix b/pkgs/tools/networking/maubot/default.nix
> @@ -0,0 +1,72 @@
> +{ lib
> +, python3
> +}:
> +let python = python3.override {

Fair, it's something reviewers can't ever agree on :laughing:.

In general I wouldn't have made this suggestion if there had been more arguments, with only 2, things never become hard to look at in diffs imo.

It would be great if we could still get a new line after the arguments, separating it from the overlays.
