From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-mobile: init
Date: Thu, 19 Jan 2023 21:51:51 +0000
Message-ID: <206054.rc1081908100@nixpkgs.nixlore.dev>
In-Reply-To: <206054.patch.908d35d64734@nixpkgs.nixlore.dev>
References: <206054@nixpkgs.nixlore.dev> <206054.patch.908d35d64734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206054#discussion_r1081908100
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/mobile-config.nix b/pkgs/applications/networking/browsers/firefox/mobile-config.nix
> @@ -0,0 +1,113 @@
> [...]
> +    }
> +
> +    defaultPref('general.useragent.override', 'Mozilla/5.0 (Android 11; Mobile; rv:96.0) Gecko/96.0 Firefox/96.0');
> +    defaultPref('browser.urlbar.suggest.topsites', false);
> +    defaultPref('browser.urlbar.suggest.engines', false);
> +    defaultPref('browser.newtabpage.enabled', true);
> +
> +    // Enable android-style pinch-to-zoom

What's the pros/cons of setting these preferences in `programs.firefox.preferences` vs in `wrapFirefox firefox-unwrapped`?
