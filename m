From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solo5: mark broken
Date: Fri, 10 Feb 2023 17:04:02 +0000
Message-ID: <215691.c1426093427@nixpkgs.nixlore.dev>
In-Reply-To: <215691@nixpkgs.nixlore.dev>
References: <215691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215691#issuecomment-1426093427
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solo5 doesn't have many dependencies and a stable API, so its unusual that it would break or break other things. I'm bisecting to figured out what when wrong.
