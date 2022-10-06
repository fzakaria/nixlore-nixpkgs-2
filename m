From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-slack: 1.11.0 -> 2.0.1
Date: Thu, 06 Oct 2022 13:45:25 +0000
Message-ID: <194726.c1270079442@nixpkgs.nixlore.dev>
In-Reply-To: <194726@nixpkgs.nixlore.dev>
References: <194726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194726#issuecomment-1270079442
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mkYarnPackage requires copying the package.json to nixpkgs, because it is used for eval-time stuff, namely to set the pname and version of the derivation. This is why ofborg fails.
