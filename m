From: "johannwagner" <johannwagner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/librenms: init at 23.9.1
Date: Mon, 05 Jun 2023 15:33:55 +0000
Message-ID: <233991.r1462767134@nixpkgs.nixlore.dev>
In-Reply-To: <233991@nixpkgs.nixlore.dev>
References: <233991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233991#pullrequestreview-1462767134
X-GitHub-Login: johannwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,

right now, this is a huge PR since composer2nix and the LDAP configuration. You may want to think about removing the very specific LDAP configuration and introduce an LDAP settings object - similar to other software  Not sure, if we want to go through the pain to keep this in sync with upstream. 

Otherwise, this looks promising.
