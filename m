From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_No_such_schema_=E2=80=9Corg.gnome.mutter=E2=80=9D?=
Date: Sat, 27 Feb 2021 09:52:16 +0000
Message-ID: <114514.c787046598@nixpkgs.nixlore.dev>
In-Reply-To: <114514@nixpkgs.nixlore.dev>
References: <114514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114514#issuecomment-787046598
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![Screenshot from 2021-02-27 04-46-52](https://user-images.githubusercontent.com/28888242/109383791-dd78e200-78b6-11eb-98b0-fe126885cf08.png)

I was able to get this working. I had to use the home-manager dconf module (because of that I had to logout, but that's just a detail of how that module works IIRC). The issue here is that, ideally we'd have these as another option in the gnome3 module, and have a much better dconf module in nixpkgs. Honestly wondering what we think of the code in home-manager.

Anyways, I'm closing this. An issue we could work on is document how to properly use `gsettings` https://github.com/NixOS/nixpkgs/pull/86288 

Ref https://github.com/NixOS/nixpkgs/issues/54150
