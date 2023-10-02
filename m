From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: init at v2023.10.06
Date: Mon, 02 Oct 2023 10:54:19 +0000
Message-ID: <258301.c1742800878@nixpkgs.nixlore.dev>
In-Reply-To: <258301@nixpkgs.nixlore.dev>
References: <258301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258301#issuecomment-1742800878
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Launches and can mount a PC-98 disk image. Keyboard input stops working every time I get to a game's title screen though - not sure if upstream bug, user/config error or smth else… :slightly_frowning_face:

Trying to close it makes the window stop responding and prints a dialogue to the terminal, maybe this should have some dialogue program like `gnome.zenity` wrapped into its path for nicer behaviour?
![image](https://github.com/NixOS/nixpkgs/assets/23431373/2cf35804-b501-4079-9178-27a4f26e9b4c)
