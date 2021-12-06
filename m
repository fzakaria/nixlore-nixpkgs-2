From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex broken in master
Date: Mon, 06 Dec 2021 11:40:12 +0000
Message-ID: <148780.c986696296@nixpkgs.nixlore.dev>
In-Reply-To: <148780@nixpkgs.nixlore.dev>
References: <148780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148780#issuecomment-986696296
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, this regression was introduced via `staging-next` where the `git-annex` failure wasn't caught. Fixed on master as of 34bc3e2ae898f6f6eff2747b2e604500bfad0f5b.
