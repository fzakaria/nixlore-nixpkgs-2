From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actiona: init at 3.10.2
Date: Sat, 30 Mar 2024 10:33:51 +0000
Message-ID: <256946.rc1545270457@nixpkgs.nixlore.dev>
In-Reply-To: <256946.rc1545110129@nixpkgs.nixlore.dev>
References: <256946@nixpkgs.nixlore.dev> <256946.rc1545110129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256946#discussion_r1545270457
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/actiona/default.nix b/pkgs/applications/misc/actiona/default.nix
> @@ -0,0 +1,104 @@
> +{
> +  lib,

Please take a look at https://github.com/NixOS/rfcs/pull/166 if you haven't already.
Esentially, there will be a standardized nix formatter, which is still being worked on, but the implementation is almost complete: it's available as `nixfmt-rfc-style`. I am using it as the formatter for my newly created PRs now.
The entire repo will be mass-formatted with it in the future, so I'm using it to avoid having to do cleanup PRs.
