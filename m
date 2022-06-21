From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waf-tester: init at 0.6.10
Date: Tue, 21 Jun 2022 09:55:01 +0000
Message-ID: <178277.rc902412560@nixpkgs.nixlore.dev>
In-Reply-To: <178277.rc902087266@nixpkgs.nixlore.dev>
References: <178277@nixpkgs.nixlore.dev> <178277.rc902087266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178277#discussion_r902412560
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/waf-tester/default.nix b/pkgs/tools/security/waf-tester/default.nix
> @@ -0,0 +1,40 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +, testers
> +, waf-tester

Yes, for `testVersion`.
