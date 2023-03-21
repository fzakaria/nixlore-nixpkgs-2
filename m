From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 7.2.0 -> 8.0.0
Date: Tue, 21 Mar 2023 20:46:31 +0000
Message-ID: <221547.c1478557765@nixpkgs.nixlore.dev>
In-Reply-To: <221547@nixpkgs.nixlore.dev>
References: <221547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221547#issuecomment-1478557765
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais have you ever done bisecting using this derivation? Subbing in the source archive with a `fetchFromGitHub` fails because QEMU gets mad if you try to do the official build process from a git repo. Unless you've been able to build off a commit I suspect I'll just want to drop into a build env that uses the environment of this derivation and just build it manually as I work through the bisect. Does that sound right?
