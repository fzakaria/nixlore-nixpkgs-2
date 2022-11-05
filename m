From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signald: 0.19.1 -> 0.23.0
Date: Sat, 05 Nov 2022 19:31:45 +0000
Message-ID: <198121.c1304618215@nixpkgs.nixlore.dev>
In-Reply-To: <198121@nixpkgs.nixlore.dev>
References: <198121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198121#issuecomment-1304618215
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flakebi Cannot reproduce and the CI also agrees with the hash I pushed.

A few things that might've caused this: did you cherry-pick the commit onto another branch before building? From which country did you perform the requests? (Perhaps a different CDN is at fault, but I really hope it's not the case although I observed it once).

Can you perhaps share the fixed-output-path of `signald-deps` so that we can diff for the actual changes that caused the mismatch on your end?
