From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant.intents: init at 2023.1.25
Date: Thu, 12 Jan 2023 05:25:41 +0000
Message-ID: <210310.rc1067713626@nixpkgs.nixlore.dev>
In-Reply-To: <210310.patch.7a73ad278fe1@nixpkgs.nixlore.dev>
References: <210310@nixpkgs.nixlore.dev> <210310.patch.7a73ad278fe1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210310#discussion_r1067713626
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/intents.nix b/pkgs/servers/home-assistant/intents.nix
> @@ -0,0 +1,62 @@
> [...]
> +# tests
> +, pytest-xdist
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage {
> +  pname = "home-assistant-intents";
> +  version = "unstable-2023-01-12";

Happy to let this PR sit for a while until they get a new version out. They use a pep517 build as of 13 hours ago, so it wasn't worth it going to the week-old release.
