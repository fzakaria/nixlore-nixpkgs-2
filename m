From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangStdenv does not strip on Linux
Date: Thu, 16 Sep 2021 14:29:47 +0000
Message-ID: <138013.c920954696@nixpkgs.nixlore.dev>
In-Reply-To: <138013@nixpkgs.nixlore.dev>
References: <138013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138013#issuecomment-920954696
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this flag is added unconditionally in general, I think we can just remove it from the linux hook and instead add it in the binutils-wrapper. This should also solve the issue of this being binutils-specific and not linux-specific AIUI.
