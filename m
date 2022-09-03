From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Switch to lucid as the default toolkit
Date: Sat, 03 Sep 2022 10:18:37 +0000
Message-ID: <189543.c1236090325@nixpkgs.nixlore.dev>
In-Reply-To: <189543@nixpkgs.nixlore.dev>
References: <189543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189543#issuecomment-1236090325
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the regression you're talking about a general problem with Emacs from Nixpkgs or is it specific to this PR?

Hard to say. Strictly speaking, it's a general problem with Emacs from Nixpkgs when built with the Lucid toolkit. However, given that previously, Lucid Emacs was not built by default (was not present in the binary cache), I'd say it's also related to this PR.
