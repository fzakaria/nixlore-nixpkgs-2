From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] transmission_4: init at 4.0.3
Date: Thu, 16 Feb 2023 12:36:30 +0000
Message-ID: <215316.c1433023988@nixpkgs.nixlore.dev>
In-Reply-To: <215316@nixpkgs.nixlore.dev>
References: <215316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215316#issuecomment-1433023988
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 Can you change the CLANG_TIDY line to be unconditional, saying it doesn't work with clangStdenv (which Darwin uses by default)? I think that's better because it'll maintain support for both Darwin and clangStdenv on Linux users. (Also: the clang-tidy mechanism is a noop for non-Clang stdenv users right now anyways.)
