From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages: move to nodejs-14_x, regenerate
Date: Tue, 07 Dec 2021 08:42:29 +0000
Message-ID: <149120.c987696607@nixpkgs.nixlore.dev>
In-Reply-To: <149120@nixpkgs.nixlore.dev>
References: <149120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149120#issuecomment-987696607
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rust-analyzer should be build by the same node that VS Code is using and that if I am not mistaken is still `nodejs-14`. So, rather than upgrading, it makes sense to add a comment to that effect instead.
