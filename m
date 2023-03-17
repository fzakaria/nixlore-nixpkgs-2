From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperwork: Patch broken libreoffice path
Date: Fri, 17 Mar 2023 19:29:46 +0000
Message-ID: <221163.c1474310067@nixpkgs.nixlore.dev>
In-Reply-To: <221163@nixpkgs.nixlore.dev>
References: <221163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221163#issuecomment-1474310067
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that you submitted the patch upstream (thank you!) and that it was accepted. Can you rewrite the PR to use fetchpatch instead? (fetchpatch is preferred so that the size of nixpkgs as a git repo increases less, even though for such a small patch the difference is small)
