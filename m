From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octoprint: assorted plugin maintenance
Date: Fri, 09 Oct 2020 05:13:15 +0000
Message-ID: <99998.rc502193031@nixpkgs.nixlore.dev>
In-Reply-To: <99998.rc501820560@nixpkgs.nixlore.dev>
References: <99998@nixpkgs.nixlore.dev> <99998.rc501820560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99998#discussion_r502193031
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -272,15 +272,34 @@ in {
> [...]
> +      owner = "AliceGrey";
> +      repo = "OctoprintKlipperPlugin";
> +      rev = version;
> +      sha256 = "15yg2blbgqp2gdpsqqm8qiiznq5qaq8wss07jimkl0865vrvlz7l";
> +    };
> +
> +    meta = with stdenv.lib; {
> +      description = "A plugin for a better integration of Klipper into OctoPrint.";

Fixed :)
