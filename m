From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.inotify: init at 3.0.0
Date: Sun, 28 Aug 2022 19:52:47 +0000
Message-ID: <188630.rc956774076@nixpkgs.nixlore.dev>
In-Reply-To: <188630.rc956757738@nixpkgs.nixlore.dev>
References: <188630@nixpkgs.nixlore.dev> <188630.rc956757738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188630#discussion_r956774076
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/inotify/default.nix b/pkgs/development/php-packages/inotify/default.nix
> @@ -0,0 +1,19 @@
> +{ buildPecl
> +, lib

That's objectively worse when viewing diffs and doing merges. Is that really a rule for php packages?
