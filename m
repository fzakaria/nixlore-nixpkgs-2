From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Firefox nix addon support
Date: Wed, 02 Dec 2020 09:03:05 +0000
Message-ID: <91724.rc533999554@nixpkgs.nixlore.dev>
In-Reply-To: <91724.patch.7c8994e40e41@nixpkgs.nixlore.dev>
References: <91724@nixpkgs.nixlore.dev> <91724.patch.7c8994e40e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91724#discussion_r533999554
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/firefox.section.md b/doc/builders/packages/firefox.section.md
> @@ -0,0 +1,40 @@
> [...]
> +
> +## Build wrapped Firefox with extensions and policies
> +
> +The `wrapFirefox` function allows to pass policies, preferences and extension that are available to firefox. With the help of `fetchFirefoxAddon` this allows build a firefox version that already comes with addons pre-installed:
> +
> +```nix
> +{
> +  myFirefox = wrapFirefox firefox-unwrapped {

Please have a look at this.
