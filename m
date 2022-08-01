From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss: 2021-06-21 -> 2022-08-01
Date: Mon, 01 Aug 2022 21:55:10 +0000
Message-ID: <184496.rc934948959@nixpkgs.nixlore.dev>
In-Reply-To: <184496.rc934906796@nixpkgs.nixlore.dev>
References: <184496@nixpkgs.nixlore.dev> <184496.rc934906796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184496#discussion_r934948959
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

Sigh, time to polish my bikeshed paintbrush! I can see why you prefer "updating" to "starting" even though "starting" is more accurate (since it won't perform the migrations until you press Go in the UI). But "when first visiting" is strictly less clear than "when you first use" (or "visit"), because 1) the agent of "visiting" is not specified and is weakly implied by the grammar to be "the `tt-rss` service", which is of course nonsense, and 2) "visiting" is in a continuous tense, whereas the upgrade is performed once when you take a specific action.
