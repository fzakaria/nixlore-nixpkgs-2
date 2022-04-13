From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncplay: Allow disabling GUI
Date: Wed, 13 Apr 2022 22:32:56 +0000
Message-ID: <168551.r941621930@nixpkgs.nixlore.dev>
In-Reply-To: <168551@nixpkgs.nixlore.dev>
References: <168551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168551#pullrequestreview-941621930
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> I also removed the explicit `shiboken2` dependency, it's not needed.

:+1: Looks like it got merged into PySide2: https://github.com/Syncplay/syncplay/blob/77ce05d02d6292bbdf54a0a207488ec554e38182/syncplay/vendor/Qt.py#L1052-L1057

I tested the PR locally and it works here, too. Even the client works without GUI, which I didn't realize was a usecase they supported.

Reviewed-by: solson <solson@users.noreply.github.com>
