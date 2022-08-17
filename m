From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/spice-webdavd: init
Date: Wed, 17 Aug 2022 10:36:29 +0000
Message-ID: <186536.c1217837149@nixpkgs.nixlore.dev>
In-Reply-To: <186536@nixpkgs.nixlore.dev>
References: <186536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186536#issuecomment-1217837149
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! Sharing that new directory worked just fine the first try (:

And, yes.. Random files sneak into it and I have a hex `1b` (invalid unicode) file, another with spaces, and yet another with Hebrew.. The builtin `ls` and `exa` seem to also disagree about how to display those. (^:

(Also, removing the invalid unicode file makes remote-viewer crash instead. Delightful!)
