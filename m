From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octoprint: assorted plugin maintenance
Date: Thu, 08 Oct 2020 15:39:35 +0000
Message-ID: <99998.rc501820560@nixpkgs.nixlore.dev>
In-Reply-To: <99998.patch.a742a83a6e78@nixpkgs.nixlore.dev>
References: <99998@nixpkgs.nixlore.dev> <99998.patch.a742a83a6e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99998#discussion_r501820560
X-GitHub-Login: IvarWithoutBones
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

`meta.description` should not end with a period as per the [contributing guidelines](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes).
