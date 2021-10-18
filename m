From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpnpass: init at 0.1
Date: Mon, 18 Oct 2021 13:48:43 +0000
Message-ID: <141468.rc730941064@nixpkgs.nixlore.dev>
In-Reply-To: <141468.rc727836651@nixpkgs.nixlore.dev>
References: <141468@nixpkgs.nixlore.dev> <141468.rc727836651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141468#discussion_r730941064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/alpnpass/default.nix b/pkgs/applications/networking/alpnpass/default.nix
> @@ -0,0 +1,32 @@
> +{ buildGoModule
> +, fetchFromGitHub
> +, lib
> +}:
> +
> +buildGoModule {
> +  pname = "alpnpass";
> +  version = "2021-08-09";

That rule still applies, no matter if the software has releases or not.

> I'd be happy to adapt this when we arrive at a convention after some more deliberation (i.e. discourse.nixos.org/t/brainstorming-for-rfc-pname-and-version/12873), but until that time I prefer 2021-08-09 over unstable-2021-08-09.

It is very easy to convert unstable-XXXX-XX-XX to any new format, not when the version format is XXXX-XX-XX which is a valid format used by some projects. Please just accept the suggestion that we can continue with the PR.
