From: "fdietze" <fdietze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix herbstluftwm session command with other desktop managers
Date: Fri, 19 Jan 2024 09:11:29 +0000
Message-ID: <237364.c1900028201@nixpkgs.nixlore.dev>
In-Reply-To: <237364@nixpkgs.nixlore.dev>
References: <237364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237364#issuecomment-1900028201
X-GitHub-Login: fdietze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@B4rc1 Thanks for your effort and sorry for my long silence! I just wanted to test your fix, but currently my internet connection is way too bad...

What I would test:

```
desktopManager.xfce.enable = true;
windowManager.herbstluftwm.enable = true;
```

And then try to login with those sessions:
- `none+herbstluftwm`
- `xfce+herbstluftwm`

If both just work, we have a fix.
