From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Fri, 02 Sep 2022 09:35:46 +0000
Message-ID: <128749.c1235285660@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-1235285660
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is your level of interest on this ?
It needs to be tested with several packages to see if the hash difference appears on different platforms for different packages. If it does, I don't think it's a problem, it's just a matter of making nix expressions that take into account the different hashes for different platform. (I think the vscode package has similar things).

if you are interested in doing 3 tests with js packages you are interested in, and reporting the results, that would be amazing.
After that, we can try to make a decision whether to merge or not. I'm personally in favour.
