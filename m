From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: Remove unused patches
Date: Wed, 15 Jun 2022 09:18:02 +0000
Message-ID: <177646.c1156219577@nixpkgs.nixlore.dev>
In-Reply-To: <177646@nixpkgs.nixlore.dev>
References: <177646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177646#issuecomment-1156219577
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



Edit: I made the mistake and checked whether any firejail branch contained the upstream commits (`git branch --contains ...`) making our patches obsolete.
But upstream uses tags not branches so my check made me think we'd still be packaging a version that does not contain those changes, i.e. `git tag --contains ...` showed that the current version `0.9.70` indeed contains both fixes.

That was an error on my side, but still, it could've easily been avoided by providing more details/commentary in your initial PR.
