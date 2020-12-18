From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: support SVG icons
Date: Fri, 18 Dec 2020 19:10:49 +0000
Message-ID: <107156.c748268392@nixpkgs.nixlore.dev>
In-Reply-To: <107156@nixpkgs.nixlore.dev>
References: <107156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107156#issuecomment-748268392
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Off top my head Emacs uses an .svg icon on my system. You can also run:

```
$ G_MESSAGES_DEBUG=Helpers.IconFetcher rofi -show drun -show-icons
```

which will list supported image formats and compare before / after.
