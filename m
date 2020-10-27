From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types.nix: fix missing inherit
Date: Tue, 27 Oct 2020 09:17:21 +0000
Message-ID: <101743.c717101488@nixpkgs.nixlore.dev>
In-Reply-To: <101743@nixpkgs.nixlore.dev>
References: <101743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101743#issuecomment-717101488
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 That's correct. The ofborg eval failed because master failed to eval at that point in time (despite this PR fixing that).

@kini This is because of proponents of GitHub Actions. Without this immediate failure, the editorconfig check used to give PRs a green checkmark, making people think they are good to merge, even though they're still working through ofborg. Whether this is good or bad is subjective, but that's why it is. (Note: it's not ofborg marking the PR as failed (unless it should be), but a GitHub Action.)
