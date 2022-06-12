From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: markdown option docs
Date: Sun, 12 Jun 2022 09:38:55 +0000
Message-ID: <176146.c1153115597@nixpkgs.nixlore.dev>
In-Reply-To: <176146@nixpkgs.nixlore.dev>
References: <176146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176146#issuecomment-1153115597
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

invalid xml errors are probably most often caused by `<⋯>` links, those are easy to spot. the rest of the MD syntax should usually be valid xml, but hopefully we'll catch that in review. and as you say, temporart state—worst case, it's slightly less sightly until we complete the migration. (which hopefully happens before 22.11!)
