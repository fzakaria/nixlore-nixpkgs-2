From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is it time to remove flatbuffers 1.12?
Date: Wed, 11 May 2022 19:32:38 +0000
Message-ID: <172596.c1124210144@nixpkgs.nixlore.dev>
In-Reply-To: <172596@nixpkgs.nixlore.dev>
References: <172596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172596#issuecomment-1124210144
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling -Werror is always reasonable, but if there's no users left in nixpkgs I think it's ok to drop it. Unless the maintainer @teh or someone else still has a use for this (do a scream test by removing it, I guess)
