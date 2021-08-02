From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] upgrade msbuild and fix omnisharp-roslyn
Date: Mon, 02 Aug 2021 21:55:31 +0000
Message-ID: <132165.c891359854@nixpkgs.nixlore.dev>
In-Reply-To: <132165@nixpkgs.nixlore.dev>
References: <132165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132165#issuecomment-891359854
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, this also fixed an issue I had using omnisharp for emacs-lsp where omnisharp would find the embedded msbuild 16.8 but then claim it needed at least msbuild 16.8, which was strange. Much of the log messages seem to be duplicated, but that might not be due to omnisharp. Looking forward to the merge!
