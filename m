From: "skycatminepokie" <skycatminepokie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Crafty Controller
Date: Tue, 03 Nov 2026 02:54:49 +0000
Message-ID: <212543.c6594251716@nixpkgs.nixlore.dev>
In-Reply-To: <212543@nixpkgs.nixlore.dev>
References: <212543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212543#issuecomment-6594251716
X-GitHub-Login: skycatminepokie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried doing this on my own. So that others can work from where I started, this is as far as I got. Note that this is my first time packaging something, so I probably broke some standard practices. The final problem I ran into is that crafty both modifies in the directory it launches from *and* must be launched from the program's source directory. Since that's in the nix store, I have no clue how to work around that without patching the source, and I'm out of steam lol. Work attached.

zip
[craftycontrollerwork.zip](https://github.com/user-attachments/files/34301133/craftycontrollerwork.zip)

Individual files, if you don't want to download a zip
(nix files had to have extension changed cuz github)
[crafty.patch](https://github.com/user-attachments/files/34301094/crafty.patch)
[crafty-controller-4.nix.txt](https://github.com/user-attachments/files/34301124/crafty-controller-4.nix.txt)
[crafty-controller-4-unwrapped.nix.txt](https://github.com/user-attachments/files/34301122/crafty-controller-4-unwrapped.nix.txt)
[default.nix.txt](https://github.com/user-attachments/files/34301123/default.nix.txt)
