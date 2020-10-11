From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugs: fix build on darwin
Date: Sun, 11 Oct 2020 19:26:55 +0000
Message-ID: <100216.c706755817@nixpkgs.nixlore.dev>
In-Reply-To: <100216@nixpkgs.nixlore.dev>
References: <100216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100216#issuecomment-706755817
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gccStdenv would be used in place of regular stdenv, not in buildInputs.
But what is the issue with Clang exactly?

On Ne, říj 11, 2020 at 11:57, Ben Siraphob <notifications@github.com>
wrote:
> @jtojnar could you help take a look as well?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or unsubscribe.
>
