From: "AshleyYakeley" <AshleyYakeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: joplin-desktop: clicking on links does not open a browser
Date: Sat, 04 Feb 2023 20:40:20 +0000
Message-ID: <200833.c1416845562@nixpkgs.nixlore.dev>
In-Reply-To: <200833@nixpkgs.nixlore.dev>
References: <200833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200833#issuecomment-1416845562
X-GitHub-Login: AshleyYakeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a workaround for this?

I tried
```
xdg.portal = { enable = true; xdgOpenUsePortal = true; };
```

but it didn't help.
