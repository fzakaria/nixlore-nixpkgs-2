From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sudo-rs: init at 0.2.0
Date: Tue, 05 Sep 2023 16:24:34 +0000
Message-ID: <252418.c1706948974@nixpkgs.nixlore.dev>
In-Reply-To: <252418@nixpkgs.nixlore.dev>
References: <252418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252418#issuecomment-1706948974
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/compare/master...nbraud:nixpkgs:nixos/sudo-rs well there's this but no pr yet.

regardless of that, what could be done is: clone nixpkgs, remove the assertion for sudo-rs, start a vm with security.sudo.package = pkgs.sudo-rs and report the missing features it complains about to the sudo-rs repo
