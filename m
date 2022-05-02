From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Mon, 02 May 2022 21:01:39 +0000
Message-ID: <161788.c1115363365@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1115363365
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to use Calamares with a TUI and without mouse? I have not found anything useful in a quick search.

As far as I know it's GUI only, however I see no reason why the module itself couldn't be adapted into a TUI. So long as the correct inputs are fed to it it should work independent of calamares.

I made the changes to Network, I'll push it after testing it a few times. Other than that everything looks good!
