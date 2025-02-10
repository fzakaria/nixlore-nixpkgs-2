From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dynamic Magma with `cudaSupport`
Date: Mon, 10 Feb 2025 22:20:03 +0000
Message-ID: <239237.c2649374036@nixpkgs.nixlore.dev>
In-Reply-To: <239237@nixpkgs.nixlore.dev>
References: <239237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239237#issuecomment-2649374036
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pytorch faced the same issue in the past and they decided to split the library into several pieces

reference https://github.com/pytorch/pytorch/issues/39968

code: https://github.com/pytorch/pytorch/blob/681894546bd1d823ede4d89727e63e7c2d50a438/c10/macros/Export.h#L101-L139
