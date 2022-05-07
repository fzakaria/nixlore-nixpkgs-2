From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newaita-icon-theme: init at unstable-2021-07-22
Date: Sat, 07 May 2022 23:47:53 +0000
Message-ID: <171137.c1120318006@nixpkgs.nixlore.dev>
In-Reply-To: <171137@nixpkgs.nixlore.dev>
References: <171137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171137#issuecomment-1120318006
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These themes inherit directly from breeze. Maybe `breeze-icons` should be in the `propagatedBuildInputs`  too.

The package size is around 200 MB. Using `jdupes` to replace duplicated files with symlinks may be a good idea in order to reduce the size on disk.
