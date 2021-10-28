From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grab-site: 2.2.0 -> 2.2.2; pythonPackages.ludios_wpull: 3.0.7 -> 3.0.9
Date: Thu, 28 Oct 2021 10:37:02 +0000
Message-ID: <142826.rc738260760@nixpkgs.nixlore.dev>
In-Reply-To: <142826.patch.b5e87f5f2e40@nixpkgs.nixlore.dev>
References: <142826@nixpkgs.nixlore.dev> <142826.patch.b5e87f5f2e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142826#discussion_r738260760
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/grab-site/default.nix b/pkgs/tools/backup/grab-site/default.nix
> @@ -4,24 +4,32 @@ let
>      self = python;
>      packageOverrides = self: super: {

I don't like the fact that we're overriding Python here, but considering we're already doing it, it's not a blocker for this PR IMO.
