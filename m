From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage1: chroot stage 2 init exists check so symlink resolve
Date: Wed, 10 Feb 2021 13:59:23 +0000
Message-ID: <111802.c776723695@nixpkgs.nixlore.dev>
In-Reply-To: <111802@nixpkgs.nixlore.dev>
References: <111802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111802#issuecomment-776723695
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'm in favour of the warning approach. As far as I understand the shell snippet you wrote there, it will loop indefinitely if a symlink loop is found, and checking against that is IMHO a little beyond the complexity limit of what should be done in shell. not to say that we have no such code in nixpkgs…
