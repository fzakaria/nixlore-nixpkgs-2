From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fcitx5: autostart with xserver
Date: Thu, 17 Jun 2021 11:19:08 +0000
Message-ID: <125303.c863154624@nixpkgs.nixlore.dev>
In-Reply-To: <125303@nixpkgs.nixlore.dev>
References: <125303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125303#issuecomment-863154624
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It depends on your desktop manager that if autostart is launched using systemd. For KDE, a special config should be enabled to use systemd to start these desktop files, otherwise, KDE launch them by itself.

I just use xmonad and sddm without others, so it may be the problem. Should I revert this pr or do something else? 

Here is a new problem. DE can run these automatically, but how about WM? What is the best method to make it work togather without collision. Currently, the systemd unit may cause collision with DE.
