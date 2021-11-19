From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grab-site: 2.2.0 -> 2.2.2; pythonPackages.ludios_wpull: 3.0.7 -> 3.0.9
Date: Fri, 19 Nov 2021 12:30:13 +0000
Message-ID: <142826.rc753152425@nixpkgs.nixlore.dev>
In-Reply-To: <142826.patch.b5e87f5f2e40@nixpkgs.nixlore.dev>
References: <142826@nixpkgs.nixlore.dev> <142826.patch.b5e87f5f2e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142826#discussion_r753152425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/grab-site/default.nix b/pkgs/tools/backup/grab-site/default.nix
> @@ -3,25 +3,26 @@ let
>    python = python37.override {

Do we really need to use python37?
