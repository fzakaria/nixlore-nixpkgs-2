From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foot: 1.5.1 -> 1.6.2
Date: Sun, 20 Dec 2020 18:01:53 +0000
Message-ID: <107265.c748640142@nixpkgs.nixlore.dev>
In-Reply-To: <107265@nixpkgs.nixlore.dev>
References: <107265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107265#issuecomment-748640142
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like using a fixed seed for input generation does the trick in terms of deterministic build outputs: I was able to get the exact same build result for gcc PGO build on two different x86_64 machines.
