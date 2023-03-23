From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tree-wide: convert rust with git deps to importCargoLock
Date: Thu, 23 Mar 2023 08:26:52 +0000
Message-ID: <221716.r1354066723@nixpkgs.nixlore.dev>
In-Reply-To: <221716@nixpkgs.nixlore.dev>
References: <221716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221716#pullrequestreview-1354066723
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yu-re-ka could you provide a description of the differences between this and #217084? Is it mainly that it only uses `importCargoLock` for git deps?

Also, is this PR also setting a new guideline that should be followed by packagers? If so, I think it should be mentioned in the manual.
