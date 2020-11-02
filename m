From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cfdyndns: add apikeyFile option
Date: Mon, 02 Nov 2020 15:40:18 +0000
Message-ID: <102376.c720549393@nixpkgs.nixlore.dev>
In-Reply-To: <102376@nixpkgs.nixlore.dev>
References: <102376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102376#issuecomment-720549393
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I was just a little cautious because I haven't introduced any breaking changes before.
You're absolutely right, though. It's way too simple to accidentally add secrets into the nix store at the moment.
I've added a new commit to remove the option now. If I should combine the commits or there's anything else let me know.
