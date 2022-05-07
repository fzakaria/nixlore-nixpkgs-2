From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pls: init at 4.0.3
Date: Sat, 07 May 2022 21:00:04 +0000
Message-ID: <171814.c1120289489@nixpkgs.nixlore.dev>
In-Reply-To: <171814@nixpkgs.nixlore.dev>
References: <171814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171814#issuecomment-1120289489
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The upstream repo contains [tests](https://github.com/dhruvkb/pls/tree/main/tests). It's recommended to run them. At first glance it looks that [`pytestCheckHook`](https://github.com/dhruvkb/pls/blob/main/pyproject.toml#L27) could be used.

Thanks, will try to get this to work. First try didn't, it just said "0 tests found" or something like it.
Perhaps testing can only be done when installing from Github, as opposed to the Pypi source I chose now.
