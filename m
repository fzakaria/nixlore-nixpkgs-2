From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Mon, 14 Aug 2023 02:05:48 +0000
Message-ID: <239450.c1676569327@nixpkgs.nixlore.dev>
In-Reply-To: <239450@nixpkgs.nixlore.dev>
References: <239450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450#issuecomment-1676569327
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used `--run cd X` instead of `--chdir` in makeWrapper as `chdir` doesn't appear to be able to handle dynamic targets (such as `$HOME`). Alternatives suggestions welcome.
