From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: refactor mountpoints
Date: Wed, 03 Nov 2021 08:06:51 +0000
Message-ID: <144285.r796185793@nixpkgs.nixlore.dev>
In-Reply-To: <144285@nixpkgs.nixlore.dev>
References: <144285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144285#pullrequestreview-796185793
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

works as is, but it's not an entirely seemless transition since log dirs change (and the old logs aren't moved). that warrants an entry in the release notes for people who analyze those logs.

otherwise looks nice! :+1:
