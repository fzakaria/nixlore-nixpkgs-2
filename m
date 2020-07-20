From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Mon, 20 Jul 2020 08:50:53 +0000
Message-ID: <91930.c660895042@nixpkgs.nixlore.dev>
In-Reply-To: <91930@nixpkgs.nixlore.dev>
References: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-660895042
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar does this lead to Julia tests passing?

I think for every dependency they patch, it is OK to just use their patched version. I guess it could be nice to use a separate build unpatched (but using the exact same version sounds like a likely restriction), but whatever dependency does not work right away can be switched to bundled.
