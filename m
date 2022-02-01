From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `.../vim-plugins/update.py` sometimes changes hash and nothing else
Date: Tue, 01 Feb 2022 00:34:10 +0000
Message-ID: <157609.c1026352029@nixpkgs.nixlore.dev>
In-Reply-To: <157609@nixpkgs.nixlore.dev>
References: <157609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157609#issuecomment-1026352029
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq, that seems to be it! 

There's an issue on the upstream repo (https://github.com/flazz/vim-colorschemes/issues/186) as well as a PR to fix the issue (https://github.com/flazz/vim-colorschemes/pull/181).

Unfortunately the owner of the repo hasn't been active for over a year, so waiting for the PR to land probably isn't a viable solution :(
