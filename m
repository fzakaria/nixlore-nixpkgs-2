From: "rien" <rien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alot: fix ModuleNotFoundError of '_notmuch_config'
Date: Wed, 23 Mar 2022 10:03:04 +0000
Message-ID: <165255.c1076177221@nixpkgs.nixlore.dev>
In-Reply-To: <165255@nixpkgs.nixlore.dev>
References: <165255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165255#issuecomment-1076177221
X-GitHub-Login: rien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto @roosemberth I agree that this could be regarded as kind of a "hack", I've added a new output `notmuch.bindingconfig` to notmuch which contains this generated file.
