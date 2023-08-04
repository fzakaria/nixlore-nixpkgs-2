From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: darktable LLVM Clang C and C++ compiler version 11.1.0 is too old and is unsupported.
Date: Fri, 04 Aug 2023 14:05:54 +0000
Message-ID: <246964.c1665666792@nixpkgs.nixlore.dev>
In-Reply-To: <246964@nixpkgs.nixlore.dev>
References: <246964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246964#issuecomment-1665666792
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems its actually because openMP pulls the llvm version back to 11. Its this https://github.com/NixOS/nixpkgs/blob/12703229626d8622b5343d6ed513e8c18d02a50a/pkgs/applications/graphics/darktable/default.nix#L117

On August 4, 2023 2:06:55 AM PDT, Howard Do ***@***.***> wrote:
>Thanks u, but stay with me here as I'm quite new to this and need a little more help. What is the exact command to build it?
>btw, I notice in `default.nix` there's already `llvm_13`, doesn't it use clang 13 already?
>https://github.com/NixOS/nixpkgs/blob/12703229626d8622b5343d6ed513e8c18d02a50a/pkgs/applications/graphics/darktable/default.nix#L13C1-L14C1
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/issues/246964#issuecomment-1665284831
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>
