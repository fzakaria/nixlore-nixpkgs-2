From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.catboost: 1.0.5 -> 1.1.1, use ya.make
Date: Mon, 30 Jan 2023 17:12:26 +0000
Message-ID: <208317.c1409003784@nixpkgs.nixlore.dev>
In-Reply-To: <208317@nixpkgs.nixlore.dev>
References: <208317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208317#issuecomment-1409003784
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As-is this is only working without sandboxing. A more isolated build would require fixing external dependencies, like it's done with bazel.
