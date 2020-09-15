From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_GPG_Agent_Pinentry_Gnome3_window_doesn=E2=80=99t_inherit_Ad?= =?utf-8?q?waita_Dark_theme_on_NixOS_20.09?=
Date: Tue, 15 Sep 2020 01:01:06 +0000
Message-ID: <98013.c692397425@nixpkgs.nixlore.dev>
In-Reply-To: <98013@nixpkgs.nixlore.dev>
References: <98013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98013#issuecomment-692397425
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace It did work for me, even LightDM now is inheriting the Adwaita Dark theme, that I haven’t seen before. Thanks!
The commit which fixes it: https://github.com/unclechu/nixos-config/commit/4556b2029980a2303bcf0a00708053457f197646
![2020-09-15-033806_1920x1080_scrot](https://user-images.githubusercontent.com/799353/93152668-f118fd80-f707-11ea-8c37-523b83534933.png)

By the way. When the `environment.variables` are applied?
