From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: don't exit with code 1 on warnings
Date: Tue, 22 Nov 2022 12:41:23 +0000
Message-ID: <201969.r1189978028@nixpkgs.nixlore.dev>
In-Reply-To: <201969@nixpkgs.nixlore.dev>
References: <201969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201969#pullrequestreview-1189978028
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wouldn't this silence *all* warnings including eg "repository moved" warnings? that probably wouldn't be the intended effect here. @mweinelt's original patch seems like the better way to go, whether it's applied to all borgs or just the one used by the module.
