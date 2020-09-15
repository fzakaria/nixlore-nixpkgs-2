From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_GPG_Agent_Pinentry_Gnome3_window_doesn=E2=80=99t_inherit_Ad?= =?utf-8?q?waita_Dark_theme_on_NixOS_20.09?=
Date: Tue, 15 Sep 2020 01:03:23 +0000
Message-ID: <98013.c692398046@nixpkgs.nixlore.dev>
In-Reply-To: <98013@nixpkgs.nixlore.dev>
References: <98013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98013#issuecomment-692398046
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe you noticed this change because this stuff got moved into a systemd user service, and `environment.variables` does nothing for them. 

>  When the environment.variables are applied?

Do you mean how they are applied?
