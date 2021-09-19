From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantheon-tweaks: init at 1.0.1
Date: Sun, 19 Sep 2021 00:36:21 +0000
Message-ID: <138428.c922394345@nixpkgs.nixlore.dev>
In-Reply-To: <138428@nixpkgs.nixlore.dev>
References: <138428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138428#issuecomment-922394345
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I am not sure if we really need an option for this though.

`programs.pantheon-tweaks.enable` is more user-friendly than
    `services.xserver.desktopManager.pantheon.extraSwitchboardPlugs = [ pkgs.pantheon-tweaks ];`
simply because it's shorter and easiert to understand. hide complexity

i will test the pr again. changes look good
