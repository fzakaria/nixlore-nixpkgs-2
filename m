From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sun, 24 Oct 2021 18:57:37 +0000
Message-ID: <119110.c950376057@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-950376057
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do a rebase like you always do it so probably:
```bash
git rebase -i upstream/master
```
Then change the actions to `reword` for the init service commit and the package init commit like so:
```
reword aab912f3923 nixos/peertube: init service
pick eb84307edc1 nixos/tests: add peertube test
pick bd45fb64558 maintainers: Add Steven Roose
reword f965e4b2e38 peertube: init at 3.4.1
pick 5028aff2985 nixos/peertube:add release notes
```
Then change the respective commit messages to the following:
```
nixos/peertube: init service

Co-authored-by: Moritz Hedtke <Moritz.Hedtke@t-online.de>
Co-authored-by: Steven Roose <steven@stevenroose.org>
Co-authored-by: Matthias Beyer <mail@beyermatthias.de>
Co-authored-by: Ismaël Bouya <ismael.bouya@normalesup.org>
```
and
```
peertube: init at 3.4.1

Co-authored-by: Izorkin <izorkin@elven.pw> # maybe as the author of this commit seems to be Steven
Co-authored-by: Moritz Hedtke <Moritz.Hedtke@t-online.de>
Co-authored-by: Steven Roose <steven@stevenroose.org>
Co-authored-by: Matthias Beyer <mail@beyermatthias.de>
Co-authored-by: Ismaël Bouya <ismael.bouya@normalesup.org>
```
