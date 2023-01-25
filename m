From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hledger-utils: init at 1.12.1 (also init so far unpackaged dependencies)
Date: Wed, 25 Jan 2023 10:08:48 +0000
Message-ID: <212407.c1403370853@nixpkgs.nixlore.dev>
In-Reply-To: <212407@nixpkgs.nixlore.dev>
References: <212407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212407#issuecomment-1403370853
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems as if something in master changed in the meantime.

After the most recent rebase where I also had to change `setuptools_scm` to `setuptools-scm` I get a NumPy error in the `nixpkgs-review` shell, but not after a `nix-build` and running the same from the result-link. Though the stack trace also shows 2 python versions, therefore I think this is happening because of the leaking pythonpath in the review shell.

---

Though at least it recognizes hledger-utils now.
