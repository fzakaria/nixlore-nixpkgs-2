From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Thu, 26 Oct 2023 14:39:08 +0000
Message-ID: <258558.r1699830358@nixpkgs.nixlore.dev>
In-Reply-To: <258558@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#pullrequestreview-1699830358
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The output of `rg 'systemd\.services\.[a-zA-Z0-9_-]+' nixos/ -o | cut -d: -f2 | sort -u | grep -E '[A-Z]'` shows that uppercase in systemd units is fairly uncommon.
