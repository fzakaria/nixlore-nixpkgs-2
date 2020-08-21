From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] go, buildGoModule, buildGoPackage: default to go 1.15
Date: Fri, 21 Aug 2020 21:33:57 +0000
Message-ID: <95885.c678526619@nixpkgs.nixlore.dev>
In-Reply-To: <95885@nixpkgs.nixlore.dev>
References: <95885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95885#issuecomment-678526619
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @romildo for deepin.

There are some [issues with packaging deepin for NixOS](https://github.com/NixOS/nixpkgs/issues/94870). Basically it  has not been completed yet, and new upstream releases seems not to be stable enough. Currently its future is not certain.

There is a PR (https://github.com/NixOS/nixpkgs/pull/92625) which updates deepin packages on nixpkgs. I have tested and they build successfully with the changes from this PR.

So I suggest to ignore the deepin packages that does not build (possibly marking them as broken) for now and go ahead with the golang updates.
