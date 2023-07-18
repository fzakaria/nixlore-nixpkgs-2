From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing licenses in wordpressPackages set
Date: Tue, 18 Jul 2023 11:04:03 +0000
Message-ID: <202191.c1640010355@nixpkgs.nixlore.dev>
In-Reply-To: <202191@nixpkgs.nixlore.dev>
References: <202191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202191#issuecomment-1640010355
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't we mark them as unfree so they don't get cached on hydra but people can still use them if they want? Unfortunately it seems like the wordpress plugins repository https://wordpress.org/plugins/ doesn't seem to provide the license information in an easy manner. And I don't know whether it is stored somewhere else or can even be extracted from the derivation without import-from-derivation.
