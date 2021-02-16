From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tools: 4.1.3 -> 5.0
Date: Tue, 16 Feb 2021 02:34:12 +0000
Message-ID: <113246.c779542953@nixpkgs.nixlore.dev>
In-Reply-To: <113246@nixpkgs.nixlore.dev>
References: <113246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113246#issuecomment-779542953
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quite a few changes:

- https://github.com/tpm2-software/tpm2-tools/releases/tag/4.2
- https://github.com/tpm2-software/tpm2-tools/releases/tag/4.2.1
- https://github.com/tpm2-software/tpm2-tools/releases/tag/4.3.0
- https://github.com/tpm2-software/tpm2-tools/releases/tag/5.0

Do not see anything obviously troublesome.

There are some new tools and also they switched to busybox-style single executable which wrappers might interfere if the executable is a script but that probably is not the case.
