From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: binaries produced by writeHaskell are killed on startup
Date: Tue, 24 Aug 2021 10:52:12 +0000
Message-ID: <132660.c904534409@nixpkgs.nixlore.dev>
In-Reply-To: <132660@nixpkgs.nixlore.dev>
References: <132660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132660#issuecomment-904534409
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is unrelated to signing, but I do get the impression that we are missing some darwin specific fixupPhase hook.
