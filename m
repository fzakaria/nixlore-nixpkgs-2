From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libglvnd: fix build with newer clang
Date: Sat, 27 May 2023 11:03:42 +0000
Message-ID: <234117.c1565352031@nixpkgs.nixlore.dev>
In-Reply-To: <234117@nixpkgs.nixlore.dev>
References: <234117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234117#issuecomment-1565352031
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. One note and a question:

> This was discovered while working on https://github.com/NixOS/nixpkgs/pull/229786. This change silences new warnings regarding integer to pointer conversions. Targeting staging due to the number of rebuilds.

Would've been lovely to have that information in the Git commit message as well (so that it's properly documented in the Git history).

Is the Git commit message subject correct? Does this really fix the build or does it only silence some noisy warnings (as I'd expect from the diff)?
