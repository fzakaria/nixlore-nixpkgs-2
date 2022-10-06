From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: don't error out if the directory inside the archive starts with a "."
Date: Thu, 06 Oct 2022 10:43:52 +0000
Message-ID: <191355.c1269789822@nixpkgs.nixlore.dev>
In-Reply-To: <191355@nixpkgs.nixlore.dev>
References: <191355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191355#issuecomment-1269789822
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add a test case to `pkgs/build-support/fetchzip/tests.nix`.
You could use a `file://` url to fetch a built path if that's convenient.
