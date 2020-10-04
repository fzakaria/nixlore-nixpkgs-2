From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Enable libseccomp python functionality
Date: Sun, 04 Oct 2020 20:32:52 +0000
Message-ID: <99553.c703312110@nixpkgs.nixlore.dev>
In-Reply-To: <99553@nixpkgs.nixlore.dev>
References: <99553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99553#issuecomment-703312110
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check the configure script output, looks like it just needs cython (and python?) in scope to build the python component.
