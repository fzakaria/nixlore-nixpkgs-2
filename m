From: "johnjameswhitman" <johnjameswhitman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tasks/network-interfaces: Assign mac to new wlan interface instead of underlying one
Date: Tue, 31 Aug 2021 23:54:17 +0000
Message-ID: <135315.c909739127@nixpkgs.nixlore.dev>
In-Reply-To: <135315@nixpkgs.nixlore.dev>
References: <135315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135315#issuecomment-909739127
X-GitHub-Login: johnjameswhitman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @rnhmjoj. QQ on running the tests...I've been doing the following from the root of the checked-out repo on my local machine:
```sh
nix-build -I nixpkgs=. nixos/tests/networking.nix --arg networkd false
```
Is there a better way to run the tests, and is passing `-I` necessary?
