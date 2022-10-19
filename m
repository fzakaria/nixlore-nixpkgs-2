From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nix-darwin/home-manager] manual-combined.xml fails to validate
Date: Wed, 19 Oct 2022 12:10:36 +0000
Message-ID: <196651.c1283912272@nixpkgs.nixlore.dev>
In-Reply-To: <196651@nixpkgs.nixlore.dev>
References: <196651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196651#issuecomment-1283912272
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm @themaxhero temp solution works.

`manual.manpages.enable = false;` # in home-manager

still looking for a fix so i can re-enable man
