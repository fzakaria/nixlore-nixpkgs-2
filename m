From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: bluespec: unstable-2021.03.29 -> 2021.07
Date: Wed, 25 Aug 2021 23:13:46 +0000
Message-ID: <135711.c905937235@nixpkgs.nixlore.dev>
In-Reply-To: <135711@nixpkgs.nixlore.dev>
References: <135711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135711#issuecomment-905937235
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After about 15 attempts to build `bsc` and run the whole testsuite in the same derivation, maybe I should split them? 

That way I could debug all of the hard coded paths, etc in the testsuite without having to rebuilt the compiler every time. 

Thoughts?
