From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/thelounge: add ensureUsers option
Date: Sun, 30 Jan 2022 14:46:33 +0000
Message-ID: <156796.c1025158599@nixpkgs.nixlore.dev>
In-Reply-To: <156796@nixpkgs.nixlore.dev>
References: <156796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156796#issuecomment-1025158599
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @aanderse that a purely declarative approach is preferable when possible, and in this case it definitely seems like it would be. You brought up the users module - maybe something like the `mutableUsers` option could work?
