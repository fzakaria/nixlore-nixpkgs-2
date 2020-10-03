From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs spyder - ERROR: Could not find a version that satisfies the requirement parso==0.7.0 (from spyder==4.1.4) (from versions: none)
Date: Sat, 03 Oct 2020 13:52:22 +0000
Message-ID: <99455.c703107120@nixpkgs.nixlore.dev>
In-Reply-To: <99455@nixpkgs.nixlore.dev>
References: <99455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99455#issuecomment-703107120
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the popup shouldn't be there (and it has nothing to do with kite).  We shouldn't have overridden the parso and jedi versions in #98407.
