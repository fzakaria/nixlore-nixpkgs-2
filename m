From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Fri, 09 Feb 2024 17:01:25 +0000
Message-ID: <248972.c1936276288@nixpkgs.nixlore.dev>
In-Reply-To: <248972@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#issuecomment-1936276288
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been using the new version for a week, works fine (although the sudden password prompt & being denied access was very confusing until I read up on the changelog).

I think a final squash into just `coolercontrol.*: init at 1.1.0` (or individual, correctly-ordered `init`s for every derivation under `coolercontrol` if you want to be extra-proper) would be appropriate. I don't think all the intermediate fixups & bumps are of much use anymore once we merge, and some are likely covered by [this commit convention](https://github.com/NixOS/nixpkgs/blob/2565ab7b53ae6966bd08e68203a89645961849b3/CONTRIBUTING.md#commit-conventions):

> - If you have commits `pkg-name: oh, forgot to insert whitespace`: squash commits in this case. Use `git rebase -i`.
