From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: fix withMediaPlayer propagatedBuildInputs
Date: Fri, 28 Oct 2022 06:10:43 +0000
Message-ID: <197442.r1159506702@nixpkgs.nixlore.dev>
In-Reply-To: <197442@nixpkgs.nixlore.dev>
References: <197442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197442#pullrequestreview-1159506702
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~This is obviously better than using `python3` with `python38Packages`, which was not correct. But I think dropping `python3Packages` and using `python3.pkgs` (or even `let python = python3; in` and `python.pkgs`) could be even better.~

EDIT: I had the stale version of the page open didn't refresh the page before commenting.

Reviewed-by: ilkecan <ilkecan@users.noreply.github.com>
