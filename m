From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mediawiki doesn't work with postgres
Date: Wed, 27 Jul 2022 13:20:18 +0000
Message-ID: <183097.c1196754710@nixpkgs.nixlore.dev>
In-Reply-To: <183097@nixpkgs.nixlore.dev>
References: <183097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183097#issuecomment-1196754710
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looking at the module code it looks like it should be sufficient to not set `socket`. which makes sense, rarely would you want to configure *both* unix and ip connections to the database. can you test that?
