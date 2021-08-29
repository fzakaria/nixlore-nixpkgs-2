From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build2: init at 0.13.0
Date: Sun, 29 Aug 2021 16:02:20 +0000
Message-ID: <136103.c907817199@nixpkgs.nixlore.dev>
In-Reply-To: <136103@nixpkgs.nixlore.dev>
References: <136103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136103#issuecomment-907817199
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[doesn't build on darwin](https://github.com/NixOS/nixpkgs/pull/136103/checks?check_run_id=3455361572), looks like build script requires `g++` and `stdenv` defaults to using clang on darwin
