From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq_8_14: init at 8.14+rc1
Date: Fri, 17 Sep 2021 14:29:30 +0000
Message-ID: <138274.c921843491@nixpkgs.nixlore.dev>
In-Reply-To: <138274@nixpkgs.nixlore.dev>
References: <138274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138274#issuecomment-921843491
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dev/tools/make_git_revision.sh: line 3: which: command not found` can indeed also been seen in the log of the successful build at: https://github.com/coq-community/coq-nix-toolbox/pull/65/checks?check_run_id=3632607063. For some reason, in this case this is a different derivation that is built. However, on my system, I have checked that the derivation that I've built is the same as the one that has failed in CI here. So, that's strange indeed.
