From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3: 4.18.2 -> 4.18.3
Date: Thu, 05 Nov 2020 09:19:42 +0000
Message-ID: <102615.c722251506@nixpkgs.nixlore.dev>
In-Reply-To: <102615@nixpkgs.nixlore.dev>
References: <102615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102615#issuecomment-722251506
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm affraid, I cannot help here. I'm not familiar with how nix works on Darwin and I doubt that the problem is caused by this PR. I believe, the same must happen even with i3 4.18.2. You can verify it by reverting the commit:

1. `git revert` e90cfc722dceae9ac947e51fe33f66e972beb0ea
2. `nix-review rev HEAD`
