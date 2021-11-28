From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/editorconfig.yml: Don't use GitHub API for PR diff.
Date: Sun, 28 Nov 2021 22:48:23 +0000
Message-ID: <147625.c981167119@nixpkgs.nixlore.dev>
In-Reply-To: <147625@nixpkgs.nixlore.dev>
References: <147625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147625#issuecomment-981167119
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, this is now obscuring the actual `editorconfig-checker` command.
> 
> I intentionally made it so it was visible and easily understood without needing to click to expand anything.

So I should switch back to the "pipe a file" method?

So it's `cat $HOME/changed_files | xargs --no-run-if-empty editorconfig-checker -disable-indent-size` ?

And should I use a shorter input file name? Unfortunately there doesn't even seem to be any documentation which files are persisted between steps.

Also I should probably use the shorthand `-r` for `--no-run-if-empty` ?

Feel free to push that change to this branch - I will *maybe* be able to do this tomorrow but not sure.

Also thank you for the nice reviews.
