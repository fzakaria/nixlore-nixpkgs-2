From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Fri, 17 Mar 2023 10:05:31 +0000
Message-ID: <221229.c1473585718@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1473585718
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, my opinion is also that we should delete it, and either replace it with the built-in anki one, or with https://github.com/ankicommunity/anki-sync-server-rs (which also supports the new protocol)

Neither of those are backwards compatible with the nixos module though, and I feel like it'll be easier to do that deletion separately from this PR.
