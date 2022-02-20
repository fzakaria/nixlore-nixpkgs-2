From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```nixos-rebuild test``` with ```users.mutableUsers = false;``` erases user and root credentials permanently
Date: Sun, 20 Feb 2022 19:22:48 +0000
Message-ID: <161072.c1046303968@nixpkgs.nixlore.dev>
In-Reply-To: <161072@nixpkgs.nixlore.dev>
References: <161072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161072#issuecomment-1046303968
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess a warning that any destructive actions done by activation will not be able to be rollbacked would not be out of place.
