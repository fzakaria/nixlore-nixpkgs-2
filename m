From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: package tests to validate binary interop
Date: Wed, 11 May 2022 12:31:25 +0000
Message-ID: <172563.c1123697713@nixpkgs.nixlore.dev>
In-Reply-To: <172563@nixpkgs.nixlore.dev>
References: <172563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172563#issuecomment-1123697713
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There might be cases where we have a patch for the javascript side, but the rust engines are not getting a patch tag at all. This would break the test. This is rare, but happens sometimes.
