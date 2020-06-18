From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmail: add missing dependency (kdepim-addons)
Date: Thu, 18 Jun 2020 09:09:23 +0000
Message-ID: <90511.c645888768@nixpkgs.nixlore.dev>
In-Reply-To: <90511@nixpkgs.nixlore.dev>
References: <90511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90511#issuecomment-645888768
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've not got any kde applications in `environment.systemPackages`. I just install them with `nix-env`. The only global KDE setting I have is `services.xserver.desktopManager.plasma5.enable = true;`. This is in NixOS 20.03.
