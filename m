From: "ostrolucky" <ostrolucky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add rutorrent service
Date: Sun, 26 Nov 2023 17:57:25 +0000
Message-ID: <216713.c1826847681@nixpkgs.nixlore.dev>
In-Reply-To: <216713@nixpkgs.nixlore.dev>
References: <216713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216713#issuecomment-1826847681
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried this branch. What's a minimal configuration for making the webui work?

```nix
services.rutorrent.enable = true;
services.rtorrent.enable = true;
```

Don't seem to cut it, no http server seems to be listening
