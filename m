From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packet-cli: 0.0.7 -> 0.0.8
Date: Fri, 07 Aug 2020 05:40:19 +0000
Message-ID: <94847.c670336345@nixpkgs.nixlore.dev>
In-Reply-To: <94847@nixpkgs.nixlore.dev>
References: <94847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94847#issuecomment-670336345
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this tool's binary is meant to be `packet`. In the interest of backward compatibility, I added another commit that symlinked `packet`to the existing `packet-cli`.
