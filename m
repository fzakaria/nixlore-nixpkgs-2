From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valo: init at 0.2.2
Date: Sat, 22 Aug 2020 05:29:39 +0000
Message-ID: <95871.c678597658@nixpkgs.nixlore.dev>
In-Reply-To: <95871@nixpkgs.nixlore.dev>
References: <95871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95871#issuecomment-678597658
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm Thanks for the review!

We add the module because we want to configure a `setcap` wrapper for `valo` (`security.wrappers.valo.source = "${pkgs.valo.out}/bin/valo"`).
