From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate modules docs to markdown
Date: Fri, 30 Dec 2022 19:59:36 +0000
Message-ID: <175586.c1368072339@nixpkgs.nixlore.dev>
In-Reply-To: <175586@nixpkgs.nixlore.dev>
References: <175586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175586#issuecomment-1368072339
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we could make it invisible/internal (can't remember the distinction) for now and add a `{ options._module.args = mkOption { internal = false; }; }` module to the main options doc.
