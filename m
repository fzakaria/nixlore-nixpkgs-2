From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq propagate ocamlBuildInputs
Date: Thu, 14 Apr 2022 10:58:32 +0000
Message-ID: <161977.c1099067045@nixpkgs.nixlore.dev>
In-Reply-To: <161977@nixpkgs.nixlore.dev>
References: <161977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161977#issuecomment-1099067045
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was my guess. Then, I would suggest that:

1. We reduce the number of versions that are built by default (8.10-8.15 is already too many).
2. We add a way to trigger the build of more versions when we need it (e.g., using a manual event trigger).

Most nixpkgs PRs do not need to be tested on large ranges of versions because they update package versions for recent package sets only.
