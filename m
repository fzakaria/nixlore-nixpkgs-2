From: "mxmlnkn" <mxmlnkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Sat, 16 Sep 2023 21:10:41 +0000
Message-ID: <253711.c1722316938@nixpkgs.nixlore.dev>
In-Reply-To: <253711@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#issuecomment-1722316938
X-GitHub-Login: mxmlnkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for the "Ran 0 tests", most of those only do use "pythonImportsCheck". Do I still have to set `doCheck = False` additionally to that?

The indexed_gzip tests should have been tested by @dmadisetti , I'm not sure what goes wrong there as it crashes with an "out of disk space" error when trying to build it locally because of one of the Rust dependencies.
