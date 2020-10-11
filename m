From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] st: enable build on darwin
Date: Sun, 11 Oct 2020 03:23:01 +0000
Message-ID: <99263.r506140438@nixpkgs.nixlore.dev>
In-Reply-To: <99263@nixpkgs.nixlore.dev>
References: <99263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99263#pullrequestreview-506140438
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff LGTM, but do you want to change the platforms list to include darwin? e.g. `platforms = platforms.linux ++ platforms.darwin;`
