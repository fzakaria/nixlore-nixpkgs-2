From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-utils: fix wrapper shebang when cross-compiling
Date: Mon, 05 Oct 2020 11:43:23 +0000
Message-ID: <99532.c703578138@nixpkgs.nixlore.dev>
In-Reply-To: <99532@nixpkgs.nixlore.dev>
References: <99532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99532#issuecomment-703578138
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am curious. Why putting makeWrapper as a `buildInput` solves it? makeWrapper definitely is not to be a buildInput...
