From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanata: add default value, doc and warning for devices
Date: Tue, 26 Sep 2023 05:49:20 +0000
Message-ID: <255813.c1734870129@nixpkgs.nixlore.dev>
In-Reply-To: <255813@nixpkgs.nixlore.dev>
References: <255813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255813#issuecomment-1734870129
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did not do so because there is likely to be a race condition if one kanata instance has devices = [ ] and there are more than one kanata instances.

A warning is added for this.
