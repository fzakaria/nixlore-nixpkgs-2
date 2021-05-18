From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] home-assistant: enable alot more component tests
Date: Tue, 18 May 2021 08:42:08 +0000
Message-ID: <123456.rc634171246@nixpkgs.nixlore.dev>
In-Reply-To: <123456.patch.27cc2b105f94@nixpkgs.nixlore.dev>
References: <123456@nixpkgs.nixlore.dev> <123456.patch.27cc2b105f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123456#discussion_r634171246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -55,6 +56,47 @@ let
> [...]
> +        src = fetchFromGitHub {
> +          owner = "bachya";
> +          repo = "pyopenuv";
> +          rev = version;
> +          sha256 = "19v5w7hqg4zhjxki412vx4wm9lpy3pd9qdm9b3s867l5w4ps672r";
> +        };
> +        nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [
> +          python3.pkgs.poetry

and that one, too.
