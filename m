From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fcitx5 doesn't work on GNOME Wayland
Date: Thu, 17 Feb 2022 08:25:46 +0000
Message-ID: <129442.c1042689183@nixpkgs.nixlore.dev>
In-Reply-To: <129442@nixpkgs.nixlore.dev>
References: <129442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129442#issuecomment-1042689183
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sagehane 
If you can't find Mozc by searching `mozc`, then restart Fcitx5 daemon by running 

```sh
fcitx5 -r
```

and try again.

If this won't fix your issue, it's entirely a different issue.
