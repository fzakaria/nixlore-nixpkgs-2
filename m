From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draft: hunter: init at 1.3.5
Date: Wed, 21 Oct 2020 09:37:02 +0000
Message-ID: <99898.c713442863@nixpkgs.nixlore.dev>
In-Reply-To: <99898@nixpkgs.nixlore.dev>
References: <99898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99898#issuecomment-713442863
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @magnetophon, I'm terribly sorry, but I don't fully understand that error either.

I do think this might be tricky to get merged into nixpkgs because it also pulls in the nixpkgs-mozilla repo to get a nightly version of the Rust compiler... not sure what the conventions are around accepting something like that here. This will be solved if https://github.com/rabite0/hunter/issues/89 ever gets closed, but it seems like the Hunter author might have disappeared? They don't have any GitHub activity in the past ~5 months.
