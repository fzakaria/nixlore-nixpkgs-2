From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove overuses of `with lib;`
Date: Sat, 28 Jan 2023 11:03:19 +0000
Message-ID: <208242.c1407374550@nixpkgs.nixlore.dev>
In-Reply-To: <208242@nixpkgs.nixlore.dev>
References: <208242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-1407374550
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! 
i am also removing a ton of global `with lib;` from `pkgs` the initial pr was https://github.com/NixOS/nixpkgs/pull/211241 and i am currently splitting it down and most changes already have been merged.

~~On my current pattern i add a `with lib;` in the `meta` attr in case that there is not yet any other usage inside `meta` (if so i do the same), i am now a bit wondering if i should continue on that pattern for `meta` or switch to something else?~~

edit: i should read Sandros comment more carefully as it already asks that question.
