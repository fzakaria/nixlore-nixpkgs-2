From: "AshleyYakeley" <AshleyYakeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: joplin-desktop: clicking on links does not open a browser
Date: Tue, 14 Feb 2023 06:17:39 +0000
Message-ID: <200833.c1429182740@nixpkgs.nixlore.dev>
In-Reply-To: <200833@nixpkgs.nixlore.dev>
References: <200833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200833#issuecomment-1429182740
X-GitHub-Login: AshleyYakeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This worked (on my MATE desktop):

```
    xdg.portal =
    {
        enable = true;
        xdgOpenUsePortal = true;
        extraPortals = [pkgs.xdg-desktop-portal-gtk];
    };
```
and then logging out and back in to my session.
