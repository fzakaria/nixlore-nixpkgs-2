From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs: integrate macport into generic drv
Date: Tue, 01 Feb 2022 14:15:33 +0000
Message-ID: <155360.c1026889496@nixpkgs.nixlore.dev>
In-Reply-To: <155360@nixpkgs.nixlore.dev>
References: <155360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155360#issuecomment-1026889496
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the tarball is available through any other means.

We could build from source instead of the patches but I wanted to preserve the previous status-quo as much as possible.

Is that what causes the [basic eval checks](https://github.com/NixOS/nixpkgs/runs/4846317134?check_suite_focus=true)? Because the URL is unchanged, it was like this before too. The only thing I did change was go from `fetchurl` to `fetchTarball` since it's actually a tarball, not just a file.
