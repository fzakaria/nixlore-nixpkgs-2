From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Session Crashes with Auto-Login
Date: Tue, 11 May 2021 15:05:47 +0000
Message-ID: <103746.c838643366@nixpkgs.nixlore.dev>
In-Reply-To: <103746@nixpkgs.nixlore.dev>
References: <103746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-838643366
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this as well. Tested in a VM with the following configuration:

```
services.xserver.displayManager.autoLogin.user = "daniel";
services.xserver.displayManager.autoLogin.enable = true;
```

The result is: user lands at a tty login instead of getting to `gdm`
