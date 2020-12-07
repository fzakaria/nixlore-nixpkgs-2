From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: lego run when account is missing
Date: Mon, 07 Dec 2020 07:29:18 +0000
Message-ID: <101482.c739728499@nixpkgs.nixlore.dev>
In-Reply-To: <101482@nixpkgs.nixlore.dev>
References: <101482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101482#issuecomment-739728499
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have hit the bug fixed by this PR. Any chance it gets merged? Also, when requesting several certificates with the same account, it seems there is a race condition somewhere, with each certificate trying to create the same account.
