From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: precompile all trampolines
Date: Thu, 18 Feb 2021 20:08:03 +0000
Message-ID: <113592.c781604293@nixpkgs.nixlore.dev>
In-Reply-To: <113592@nixpkgs.nixlore.dev>
References: <113592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113592#issuecomment-781604293
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acowley Thanks for testing! The error message does not mention trampolines, so this might be just be a bug upstream. Were you previously using a gccemacs built from the same emacs-overlay commit? 

My emacs-overlay version is `f71ad608156e63911d3529bea1ddfb02db55ab16`, but I am also using libgccjit 10 (#111166). Would be interesting if this were related to the libgccjit version.
