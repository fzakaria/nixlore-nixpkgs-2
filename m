From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] minecraft-server: add declarative setting for ops.json
Date: Tue, 14 Jul 2020 14:37:39 +0000
Message-ID: <92711.c658218407@nixpkgs.nixlore.dev>
In-Reply-To: <92711@nixpkgs.nixlore.dev>
References: <92711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92711#issuecomment-658218407
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm is this backwards compatible? Because before this PR people would use `/op` commands to imperatively write ops.json, even if `declarative = true`. But with this PR it would not use the previous ops.json anymore.
