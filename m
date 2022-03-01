From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages treewide: strictDeps all packages
Date: Tue, 01 Mar 2022 15:50:20 +0000
Message-ID: <162385.c1055585175@nixpkgs.nixlore.dev>
In-Reply-To: <162385@nixpkgs.nixlore.dev>
References: <162385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162385#issuecomment-1055585175
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien this PR includes a hold-over fix until #161575 is merged and implements basically what that does but only for `buildDunePackage`. This change should be removed when your PR is merged.
