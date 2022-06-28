From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate modules docs to markdown
Date: Tue, 28 Jun 2022 14:26:31 +0000
Message-ID: <175586.c1168797445@nixpkgs.nixlore.dev>
In-Reply-To: <175586@nixpkgs.nixlore.dev>
References: <175586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175586#issuecomment-1168797445
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we'd have to add another regex `s/$( +description =)/\1 lib.mdDoc/`, but sure why not. the resulting changes are untrustworthy without sapient review anyway, as long as it's clear that this is not a perfect process it might be pretty useful
