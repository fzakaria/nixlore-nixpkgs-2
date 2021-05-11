From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc6, gcc7, gcc8, gcc9, gcc10, gcc11: do not modify code in prePatch
Date: Tue, 11 May 2021 01:55:02 +0000
Message-ID: <121772.c837631505@nixpkgs.nixlore.dev>
In-Reply-To: <121772@nixpkgs.nixlore.dev>
References: <121772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121772#issuecomment-837631505
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `numpy` (which depends on `gfortran`) is the root cause of many changes for `x86_64-darwin`.
