From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule, buildGoPackage: default to 1.21
Date: Fri, 27 Oct 2023 14:06:02 +0000
Message-ID: <254878.c1782977893@nixpkgs.nixlore.dev>
In-Reply-To: <254878@nixpkgs.nixlore.dev>
References: <254878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254878#issuecomment-1782977893
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the change and pushing go within nixpkgs forward!

As a heads up, this also broke k3s_1_26 and k3s_1_27 (fix PR https://github.com/NixOS/nixpkgs/pull/263780).

It still compiles, so the build tests above didn't catch it, but the NixOS tests fail since the binary panics on startup when built with go1.21.
