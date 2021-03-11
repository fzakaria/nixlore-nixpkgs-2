From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 99: mediawiki-1.35.1: 5 advisories [8.8]
Date: Thu, 11 Mar 2021 19:08:34 +0000
Message-ID: <113467.c796973619@nixpkgs.nixlore.dev>
In-Reply-To: <113467@nixpkgs.nixlore.dev>
References: <113467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113467#issuecomment-796973619
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ckauhaus 
It seems to be user provided: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/mediawiki.nix#L213-L231 .
AFAICT, this issue can be closed, because there is no packaging of extensions, so it's up to the users not to install a vulnerable one.
