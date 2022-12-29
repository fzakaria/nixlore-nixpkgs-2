From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/docs: add a ctags script for nixos options
Date: Thu, 29 Dec 2022 00:33:12 +0000
Message-ID: <208173.c1366999538@nixpkgs.nixlore.dev>
In-Reply-To: <208173@nixpkgs.nixlore.dev>
References: <208173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208173#issuecomment-1366999538
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

things that should be fixed up:
1. perf testing
2. don't break api: rename functions into wrappers
3. decide if the design of putting it as an argument is a good idea
4. make the format of the metadata the same as the existing definitionsWithPositions, rather than having a new one; make it compatible with that one. if we did that then we should rename the option as "precise locations" or something like that. 
5. perf testing, since that sank the last attempt, probably
6. actually test it's the right format for ctags because i kinda didn't try putting it into the editor yet; the format is somewhere on :help tag in vim. 
7. move it to a more appropriate location, make a wrapper script for the nix eval command
