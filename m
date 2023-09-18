From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: 11 -> 16 on Darwin and Linux
Date: Mon, 18 Sep 2023 12:58:43 +0000
Message-ID: <241692.c1723356434@nixpkgs.nixlore.dev>
In-Reply-To: <241692@nixpkgs.nixlore.dev>
References: <241692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241692#issuecomment-1723356434
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`staging-next` merges will be the main events bringing new rebuilds to this jobset.  They will almost always rebuild everything of "the diff" (~45k on x86_64-darwin, ~17k x86_64-linux).  Doing it on every `staging-next` merge would probably be excessive, but I think you've already skipped one, so some time this week sounds OK to me if you think it's useful.
