From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-check-hook.sh: delete pytest bytecode after install
Date: Fri, 01 Oct 2021 18:27:36 +0000
Message-ID: <140179.c932459377@nixpkgs.nixlore.dev>
In-Reply-To: <140179@nixpkgs.nixlore.dev>
References: <140179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140179#issuecomment-932459377
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not create an entirely new hook that's always run and removes those files, i.e. not only if `pytestCheckHook` is used?

I'm not very familiar with nixpkgs hooks stacking. How the hook you propose should it be activated?

One of caveats is that hook needs to know exact pytest version (or hook should be tweaked slightly to delete all files that look remotely like pytest files).
