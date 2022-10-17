From: "sg2002" <sg2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE partition manager does not work
Date: Mon, 17 Oct 2022 10:10:04 +0000
Message-ID: <196280.c1280616512@nixpkgs.nixlore.dev>
In-Reply-To: <196280@nixpkgs.nixlore.dev>
References: <196280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196280#issuecomment-1280616512
X-GitHub-Login: sg2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, just dumped it into environment.systemPackages. Enabling it the way you described works. Thank you.

I guess the question now is can it be made to work when dumped into systemPackages? Gparted works fine that way IIRC. Like how would you discover that you have to install it with programs.partition-manager.enable?
