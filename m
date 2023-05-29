From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy.sh: use dynamic user + add defaults
Date: Mon, 29 May 2023 16:29:39 +0000
Message-ID: <234811.c1567329331@nixpkgs.nixlore.dev>
In-Reply-To: <234811@nixpkgs.nixlore.dev>
References: <234811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234811#issuecomment-1567329331
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you need to pass to the tmp file rules for it to be the dynamic user ?
I tried with just a - in place of the user and the files where owned by root which made the deployment fail.
I couldnt find any docs on using tmp file rules and dynamic user . (thats why in the end i leaned on an execprestart hook since my attempt at tmpfile rules failed )
Happy to change if you know what should be out in place of the user and group of the rule.
