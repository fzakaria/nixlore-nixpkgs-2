From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Make drop-ins less strict
Date: Sun, 26 Dec 2021 18:38:35 +0000
Message-ID: <150897.r840105418@nixpkgs.nixlore.dev>
In-Reply-To: <150897@nixpkgs.nixlore.dev>
References: <150897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150897#pullrequestreview-840105418
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, LGTM. For the record I'll note that this still isn't complete (template units, dashes, etc. - systemd's override logic is quite sophisticated...) but it's clearly a step in the right direction :)

PS: It's a big horrifying to look at the existing code (Perl, redundancies, lack of comments, bad variable names, etc.) but that's outside the scope of this PR anyway.

Reviewed-by: primeos <primeos@users.noreply.github.com>
