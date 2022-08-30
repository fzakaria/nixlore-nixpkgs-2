From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell: 1.7.0 -> 1.7.1
Date: Tue, 30 Aug 2022 16:08:33 +0000
Message-ID: <188972.c1231875057@nixpkgs.nixlore.dev>
In-Reply-To: <188972@nixpkgs.nixlore.dev>
References: <188972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188972#issuecomment-1231875057
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run the following (replace origin with the remote used for nixos/nixpkgs)
- `git fetch origin`
- `git rebase -i origin/staging`
- Editor window opens
- Remove the lines containing the unintended commits
- Save
- Check the history using `git log`
- `git push --force-with-lease`
