From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_GPG_Agent_Pinentry_Gnome3_window_doesn=E2=80=99t_inherit_Ad?= =?utf-8?q?waita_Dark_theme_on_NixOS_20.09?=
Date: Tue, 15 Sep 2020 01:13:06 +0000
Message-ID: <98013.c692401034@nixpkgs.nixlore.dev>
In-Reply-To: <98013@nixpkgs.nixlore.dev>
References: <98013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98013#issuecomment-692401034
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace 
> Do you mean how they are applied?

I specifically mean “when”, like at what stage. I assume it should have some layers. Like I could imagine env vars defied at:
1. In the earliest point of userspace running
2. Before services like systemd ones
3. Before loading X server
4. Before loading particular WM
5. After WM is loaded (for child applications)
Something like this, from bottom to top layer.
