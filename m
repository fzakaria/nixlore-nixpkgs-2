From: "snpschaaf" <snpschaaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTest: pass attrs via simpleTest/makeTest
Date: Thu, 06 Jul 2023 11:25:30 +0000
Message-ID: <241676.c1623505006@nixpkgs.nixlore.dev>
In-Reply-To: <241676@nixpkgs.nixlore.dev>
References: <241676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241676#issuecomment-1623505006
X-GitHub-Login: snpschaaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth @tfc thx for your advice. Worked as expected after setting [`node.pkgsReadOnly = false`](https://nixos.org/manual/nixos/stable/index.html#test-opt-node.pkgsReadOnly) so needed overlays are applicable again. 

Closing this one now.
