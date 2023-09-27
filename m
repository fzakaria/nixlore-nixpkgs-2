From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: fix sshd.conf validity check
Date: Wed, 27 Sep 2023 21:11:34 +0000
Message-ID: <257721.r1647559938@nixpkgs.nixlore.dev>
In-Reply-To: <257721@nixpkgs.nixlore.dev>
References: <257721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257721#pullrequestreview-1647559938
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the quick fix – and thanks for modifying the test case, too!

The reported error can be reproduced by using only the changes from the test case, and the `escapeShellArg` fixes it.

Reviewed-by: CRTified <CRTified@users.noreply.github.com>
