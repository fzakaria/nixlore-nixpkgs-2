From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: fix library install name on macOS
Date: Sun, 06 Sep 2020 08:58:09 +0000
Message-ID: <97238.c687730872@nixpkgs.nixlore.dev>
In-Reply-To: <97238@nixpkgs.nixlore.dev>
References: <97238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97238#issuecomment-687730872
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd appreciate a hint on why `nixpkgs-unstable-jobset` fails. Thanks!

Evaluation of pandoc was broken and fixed in f30e80ba9ba2562a24310c5aed88ec1399a7d5e5. If you rebase your commit on a newer revision, the error should go away.
