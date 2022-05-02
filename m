From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/gitlab: Add additional test cases
Date: Mon, 02 May 2022 13:20:43 +0000
Message-ID: <167223.c1114867618@nixpkgs.nixlore.dev>
In-Reply-To: <167223@nixpkgs.nixlore.dev>
References: <167223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167223#issuecomment-1114867618
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. The only concern I would have is the additional time needed to run those tests, and that it might timeout in Hydra. For now it's probably fine since the new tests only take a little more time compared to the GitLab startup and backup/restore test. But we should keep an eye on that if we want to add more test cases in the future.
For reference, on my fast machine it says `test script finished in 420.27s`
