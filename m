From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT6 applications: Plugin uses incompatible Qt library
Date: Tue, 20 Jun 2023 13:09:25 +0000
Message-ID: <227795.c1598745035@nixpkgs.nixlore.dev>
In-Reply-To: <227795@nixpkgs.nixlore.dev>
References: <227795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227795#issuecomment-1598745035
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm currently getting into Qt development, building my own little application and having it crash on me because of this. So i have to `export QT_QPA_PLATFORMTHEME= QT_STYLE_OVERRIDE=` to make it work. It is certainly a working workaround, but it also kinda sucks.

 Qt should automatically ignore incompatible plugins thus avoiding the crash. May you provide more information about the crash, and if your system and the development environment are from vastly different nixpkgs channels/commits?
