From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mediawiki doesn't work with postgres
Date: Wed, 27 Jul 2022 13:32:46 +0000
Message-ID: <183097.c1196769117@nixpkgs.nixlore.dev>
In-Reply-To: <183097@nixpkgs.nixlore.dev>
References: <183097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183097#issuecomment-1196769117
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looking at the module code it looks like it should be sufficient to not set `socket`. which makes sense, rarely would you want to configure _both_ unix and ip connections to the database. can you test that?

that isn't enough, at the very least `--dbtype` needs to be set. Also wiki name needs to be quoted in the script, that's a separate issue, but it probably should be fixed in the same PR.
