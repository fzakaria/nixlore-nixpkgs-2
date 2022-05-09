From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] m4: build offline documentation
Date: Mon, 09 May 2022 22:00:08 +0000
Message-ID: <172225.c1121626734@nixpkgs.nixlore.dev>
In-Reply-To: <172225@nixpkgs.nixlore.dev>
References: <172225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172225#issuecomment-1121626734
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure you cannot do this since gnum4 is used for bootstrapping, so there's probably a cyclic dependency now.

But since you say you built it it might work?
