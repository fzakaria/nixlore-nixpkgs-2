From: "LinusDierheimer" <LinusDierheimer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Sun, 24 Jul 2022 09:48:09 +0000
Message-ID: <176819.c1193283445@nixpkgs.nixlore.dev>
In-Reply-To: <176819@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#issuecomment-1193283445
X-GitHub-Login: LinusDierheimer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Yureien 

> will this be possible for the default config (not user overridable config) only?

I am against the idea of providing a config, that can't be changed by the user. What is wrong with putting it in `/etc/fastfetch/config.conf`? Starting with the next release, this file will be parsed.
