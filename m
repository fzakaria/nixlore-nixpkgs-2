From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Wed, 03 Feb 2021 07:57:31 +0000
Message-ID: <105439.c772312331@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-772312331
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have an idea about bazel_remote? If not we could mark it broken on darwin.

Seems to be the same problem as with bazel-watcher. (see https://github.com/NixOS/nixpkgs/pull/105669#issuecomment-737454090)

I tried to build bazel-watcher on top of this PR and it failed in the same way - cannot find a standard C++ header.

This might indicate a serious problem with bazel on Darwin and probably needs attention separately. I'll mark it as broken for now...
