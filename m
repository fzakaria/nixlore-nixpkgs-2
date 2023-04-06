From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burpsuite: 2023.1.2 -> 2023.2.4
Date: Thu, 06 Apr 2023 12:14:31 +0000
Message-ID: <223260.c1498966362@nixpkgs.nixlore.dev>
In-Reply-To: <223260@nixpkgs.nixlore.dev>
References: <223260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223260#issuecomment-1498966362
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've encountered some crashes of the browser (on an older stable version) and for the 2023.1.2, I can't seem to get it to run under Wayland, I ran into something very similar to this issue : https://github.com/NixOS/nixpkgs/issues/12472 but the workaround, nor the fix seems to help in any way.

Running `2023.1.2-18945 Burp Suite Community Edition` : 
```
Could not start Burp: java.lang.Error: Cannot load com.sun.java.swing.plaf.gtk.GTKLookAndFeel
```

I must mention however that I'm using Nix on Archlinux (WM : Sway) and not directly under NixOS.

I haven't tried yet `2023.2.4` and also the package from the AUR (Archlinux User Repository) is working fine under Wayland, so I believe, there could be a Nix quirk.
