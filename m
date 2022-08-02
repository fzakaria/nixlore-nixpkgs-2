From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss: 2021-06-21 -> 2022-08-01
Date: Tue, 02 Aug 2022 19:38:34 +0000
Message-ID: <184496.rc935960107@nixpkgs.nixlore.dev>
In-Reply-To: <184496.rc934906796@nixpkgs.nixlore.dev>
References: <184496@nixpkgs.nixlore.dev> <184496.rc934906796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184496#discussion_r935960107
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -134,6 +134,8 @@ Use `configure.packages` instead.
>  
>  - Add udev rules for the Teensy family of microcontrollers.
>  
> +- The `tt-rss` service performs two database migrations when you first use its web UI after upgrade; consider backing up its database before starting.

I believe (though couldn't swear to it) that the UI is essentially blank except for the "upgrade" button, so it renders the system unusable until you press the button.
