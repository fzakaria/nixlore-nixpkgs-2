From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Added checks for new addon behaviour since v91
Date: Sun, 22 Aug 2021 20:16:10 +0000
Message-ID: <133504.rc693551505@nixpkgs.nixlore.dev>
In-Reply-To: <133504.rc693549225@nixpkgs.nixlore.dev>
References: <133504@nixpkgs.nixlore.dev> <133504.rc693549225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133504#discussion_r693551505
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/firefox.section.md b/doc/builders/packages/firefox.section.md
> @@ -2,11 +2,12 @@
> [...]
>  
> -The `wrapFirefox` function allows to pass policies, preferences and extension that are available to firefox. With the help of `fetchFirefoxAddon` this allows build a firefox version that already comes with addons pre-installed:
> +The `wrapFirefox` function allows to pass policies, preferences and extension that are available to Firefox. With the help of `fetchFirefoxAddon` this allows build a Firefox version that already comes with addons pre-installed:
>  
>  ```nix
>  {
> -  myFirefox = wrapFirefox firefox-unwrapped {
> +  # Nix firefox addons only work in ESR build.

Maybe say 78/91 ESR to be clearer here. We can likely expect 91 ESR to be the last ESR series to allow for unsigned addons.
