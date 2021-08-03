From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Add `writeScript` function to shell package passthru
Date: Tue, 03 Aug 2021 09:32:28 +0000
Message-ID: <124080.c891692541@nixpkgs.nixlore.dev>
In-Reply-To: <124080@nixpkgs.nixlore.dev>
References: <124080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124080#issuecomment-891692541
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's only a build dependency. I think it's annoying because there's no *reason* for `bash.writeScript` to depend on the bootstrap stdenv, but maybe it's not a huge issue either.
