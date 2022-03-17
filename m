From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: remove ncurses flag
Date: Thu, 17 Mar 2022 09:04:29 +0000
Message-ID: <164524.c1070575190@nixpkgs.nixlore.dev>
In-Reply-To: <164524@nixpkgs.nixlore.dev>
References: <164524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164524#issuecomment-1070575190
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed. Such a case initially got me interested to look into why `-lncurses` is added in such a way.

Maybe it makes sense to include the cleanup of such pkgs into this PR. But how could they be identified?
