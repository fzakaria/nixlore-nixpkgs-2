From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.xxx with Rust requires to recompile rustc
Date: Thu, 28 Sep 2023 15:42:43 +0000
Message-ID: <207435.c1739572074@nixpkgs.nixlore.dev>
In-Reply-To: <207435@nixpkgs.nixlore.dev>
References: <207435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207435#issuecomment-1739572074
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This _is_ fixed. The rust compiler is not rebuilt for cross targets. There is no issue.

That was the entire point of #176694
