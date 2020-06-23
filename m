From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searx: fix werkzeug.contrib import
Date: Tue, 23 Jun 2020 13:13:04 +0000
Message-ID: <91356.r435766750@nixpkgs.nixlore.dev>
In-Reply-To: <91356@nixpkgs.nixlore.dev>
References: <91356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91356#pullrequestreview-435766750
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is the verbatim upstream patch you could also use `fetchpatch` and have it grab https://github.com/asciimoo/searx/commit/ab1b1ac358089d446d409026ee2a51cead2179fd.patch.

Otherwise LGTM.
