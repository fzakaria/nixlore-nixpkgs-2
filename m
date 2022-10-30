From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.*: disable postgresql tests on darwin
Date: Sun, 30 Oct 2022 15:45:45 +0000
Message-ID: <198305.c1296288111@nixpkgs.nixlore.dev>
In-Reply-To: <198305@nixpkgs.nixlore.dev>
References: <198305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198305#issuecomment-1296288111
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the investigation and opening the issue to track this! I've amended your commit to also disable the tests for `rel8` which also seems to be affected.
