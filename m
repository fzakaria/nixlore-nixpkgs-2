From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Sun, 02 Jul 2023 14:06:14 +0000
Message-ID: <240433.c1616675560@nixpkgs.nixlore.dev>
In-Reply-To: <240433@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#issuecomment-1616675560
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushing seems to have triggered it. The only change was to restore the quoting of the `install_name_tool` invocation to what it is currently in nixpkgs to make a cleaner diff (and see if it triggers a new ofborg-eval). I also rebased on current staging for my local branch. There should be no other changes in the PR.

I think this should be the PR’s final form except for changes requested by feedback.
