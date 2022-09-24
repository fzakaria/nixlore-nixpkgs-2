From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password-gui: fix crash opening file selector
Date: Sat, 24 Sep 2022 12:28:24 +0000
Message-ID: <192370.c1256957647@nixpkgs.nixlore.dev>
In-Reply-To: <192370@nixpkgs.nixlore.dev>
References: <192370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192370#issuecomment-1256957647
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce it now when starting from alacritty it crashes with:

```
(1password:430980): GLib-GIO-ERROR **: 14:19:38.331: No GSettings schemas are installed on the system
```

The fix is working for me, too 👍🏻  (I normally launch 1Password from rofi that's why it doesn't occur to me regularly)
