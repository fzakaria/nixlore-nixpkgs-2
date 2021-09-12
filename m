From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: 2.9.3 -> 3.0.1
Date: Sun, 12 Sep 2021 20:18:27 +0000
Message-ID: <136442.r752212154@nixpkgs.nixlore.dev>
In-Reply-To: <136442@nixpkgs.nixlore.dev>
References: <136442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136442#pullrequestreview-752212154
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The diff LGTM so let's merge it.

Btw the `libwebkit2gtk-4.0.so.37` pattern might break soon due to `.37` but `substituteInPlace` will emit a warning and it's still an improvement over the current situation. Just FYI as something to look out for and that could potentially be improved.

Reviewed-by: primeos <primeos@users.noreply.github.com>
