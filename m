From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipewire: 0.3.25 -> 0.3.26
Date: Tue, 27 Apr 2021 12:49:09 +0000
Message-ID: <120833.c827580370@nixpkgs.nixlore.dev>
In-Reply-To: <120833@nixpkgs.nixlore.dev>
References: <120833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120833#issuecomment-827580370
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either PR seems fine (I'm still confused about the hash syntax policy but whatever). The update script is a step in the right direction so that would be nice to have. However a more common case than new config files getting added seems to be that the available keys change, so the tests should also compare found files and warn about differences.
