From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-dev (88.0.4300.0): ozone/wayland does not work
Date: Sat, 07 Nov 2020 17:01:02 +0000
Message-ID: <103049.c723469141@nixpkgs.nixlore.dev>
In-Reply-To: <103049@nixpkgs.nixlore.dev>
References: <103049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103049#issuecomment-723469141
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I too, saw it working once.

2. Yes, local state does affect it. I was having a totally different crash until I deleted `~/.config/google-chrome*`.

3. I used to get more output, but no, that's everything, verbatim what I get from launching yesterday.

It very well could just be upstream, but I'm getting jealous of adhoc reports of those builds working on other distros. Unfortunately I don't have a lot of time/ideas.
