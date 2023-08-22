From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: 2.1.61 -> 2.1.65
Date: Tue, 22 Aug 2023 04:20:42 +0000
Message-ID: <229480.c1687393692@nixpkgs.nixlore.dev>
In-Reply-To: <229480@nixpkgs.nixlore.dev>
References: <229480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229480#issuecomment-1687393692
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@euank Thank you for initiating this update. I don't use `anki` and wanted to gauge your confidence in this update.

We merged https://github.com/NixOS/nixpkgs/pull/248866 into staging, which among other things updated `wheel` to 0.41.1. I think `anki` will be broken until https://github.com/ankitects/anki/commit/e20e7f7af12303d70be98cd0f9b36cd2ce9cde87 is picked up, which was only added in version 2.1.62. I could try to cherry-pick that change onto the current version, but I only want to take that route if we cannot update it.
