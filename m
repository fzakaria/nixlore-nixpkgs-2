From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procs: add libiconv to fix build
Date: Mon, 22 Mar 2021 20:44:49 +0000
Message-ID: <117274.c804381808@nixpkgs.nixlore.dev>
In-Reply-To: <117274@nixpkgs.nixlore.dev>
References: <117274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117274#issuecomment-804381808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build fails with the error message "ld: library not found for -liconv".
> I am using macOS so I am not sure if it is only an issue on macOS.
> If it is only a problem on macOS, I can update the PR and add the library for macOS only.

The library is only explicitly required on darwin.
