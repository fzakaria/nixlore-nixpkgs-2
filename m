From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.combine: set allowSubstitutes = true
Date: Fri, 25 Dec 2020 14:18:05 +0000
Message-ID: <107204.c751255751@nixpkgs.nixlore.dev>
In-Reply-To: <107204@nixpkgs.nixlore.dev>
References: <107204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107204#issuecomment-751255751
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that `buildEnv` hardcodes it for false, which makes sense, but in our case we also do a `postBuild` that is somewhat heavy.
