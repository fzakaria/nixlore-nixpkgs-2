From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmark: 0.29.0 -> 0.30.0; dynamically link; cleanup
Date: Tue, 22 Jun 2021 03:56:30 +0000
Message-ID: <127672.c865508105@nixpkgs.nixlore.dev>
In-Reply-To: <127672@nixpkgs.nixlore.dev>
References: <127672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127672#issuecomment-865508105
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow this is kind of a moster of a release. I looked at the release notes and they seem okay. I noticed we may want to turn off the CMARK_STATIC flag:

> If CMARK_STATIC is off, link the executable with the shared library.
> This wasn't supported before and should be the preferred way to
> package cmark on Linux distros.
