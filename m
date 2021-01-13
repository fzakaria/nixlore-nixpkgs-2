From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/firejail: wrappedPackages
Date: Wed, 13 Jan 2021 20:50:15 +0000
Message-ID: <108204.c759731204@nixpkgs.nixlore.dev>
In-Reply-To: <108204@nixpkgs.nixlore.dev>
References: <108204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108204#issuecomment-759731204
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm not mistaken, firejail picks up a generic (permissive) profile by default. By running a program with a dedicated profile (and upstream provides many) you get a tighter sandbox.
Adding profiles in ~/config/firejail does not really help as it only registers new profiles which are not used by default.
My use case for additional options is to use `--private=/some/dir` so that some proprietary programs I must run cannot see my home directory.
