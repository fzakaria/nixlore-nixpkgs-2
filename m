From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] minecraft-server: add declarative setting for ops.json
Date: Sat, 30 Jan 2021 13:45:34 +0000
Message-ID: <92711.c770214920@nixpkgs.nixlore.dev>
In-Reply-To: <92711@nixpkgs.nixlore.dev>
References: <92711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92711#issuecomment-770214920
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay how about this: Only when `declarative == true` and `ops != {}`, the `ops.json` file is overridden. This should be backwards compatible.
