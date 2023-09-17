From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sun, 17 Sep 2023 21:59:03 +0000
Message-ID: <216245.c1722578472@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1722578472
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, just got the update added and everything works good! 'Howdy-gtk' works too although it doesn't kill the process when I close the gui and does crash when I add a new model through the gui with a segmentation fault (at .howdy-gym-wrapped: line 3 it says precisely).
Also I'm thinking maybe having a desktop shortcut for the gtk app so it can be easily accessible for desktop environments.

Extra edit:
I actually had a config I made when running the program on ArchLinux, so all I did was make the script run enough that I could save the config and then added in the control values that made the camera sensor
