From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2_0_27: mark as insecure
Date: Sun, 31 Jan 2021 07:55:53 +0000
Message-ID: <111319.c770342727@nixpkgs.nixlore.dev>
In-Reply-To: <111319@nixpkgs.nixlore.dev>
References: <111319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111319#issuecomment-770342727
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gitin should be updated to 0.2.5 - the latest stable version which supports go modules and does not require obsolete libgit2

Gitin 0.2.5 requires libgit2 1.0, but we have 1.1. Feel free to package the update yourself or file an upstream bug.
