From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: custom components and lovelace modules
Date: Fri, 21 Jul 2023 20:55:13 +0000
Message-ID: <160346.rc1271104293@nixpkgs.nixlore.dev>
In-Reply-To: <160346.patch.047b9665f24c@nixpkgs.nixlore.dev>
References: <160346@nixpkgs.nixlore.dev> <160346.patch.047b9665f24c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160346#discussion_r1271104293
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/default.nix b/pkgs/servers/home-assistant/custom-components/default.nix
> @@ -0,0 +1,6 @@
> +{ callPackage
> +}:
> +
> +{
> +  prometheus-sensor = callPackage ./prometheus-query {};

should we call the directory 'prometheus-sensor' as well?
