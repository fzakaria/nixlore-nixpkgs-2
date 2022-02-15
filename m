From: "steinybot" <steinybot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: add support for Apple M1
Date: Tue, 15 Feb 2022 08:18:42 +0000
Message-ID: <160115.rc806561476@nixpkgs.nixlore.dev>
In-Reply-To: <160115.patch.5497a9278617@nixpkgs.nixlore.dev>
References: <160115@nixpkgs.nixlore.dev> <160115.patch.5497a9278617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160115#discussion_r806561476
X-GitHub-Login: steinybot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/darwin.nix b/pkgs/applications/editors/jetbrains/darwin.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src,
> +  version,
> +  ...
> +}:
> +
> +with lib;
> +
> +stdenv.mkDerivation {

I pretty much just copied what was done for Discord and Slack
