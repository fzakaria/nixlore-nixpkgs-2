From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Wed, 03 Aug 2022 09:14:04 +0000
Message-ID: <160346.rc936430191@nixpkgs.nixlore.dev>
In-Reply-To: <160346.rc810661479@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.rc810661479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r936430191
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/prometheus-query/default.nix b/pkgs/servers/home-assistant/custom-components/prometheus-query/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, fetchFromGitHub
> +}:
> +
> +let
> +  pname = "prometheus_sensor";
> +  version = "1.0.0";
> +in
> +stdenv.mkDerivation {

PING @graham33, would be nice to get this in some time soon.
