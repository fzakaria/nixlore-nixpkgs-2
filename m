From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Fix regression on ARM+static when enabling hardening
Date: Tue, 23 Mar 2021 02:13:37 +0000
Message-ID: <115363.r618135428@nixpkgs.nixlore.dev>
In-Reply-To: <115363@nixpkgs.nixlore.dev>
References: <115363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115363#pullrequestreview-618135428
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good to me still.

The only comment that I have is that if static+pie doesn't work on arm, we might as well mark it as broken on anything that is not x86_64.

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
