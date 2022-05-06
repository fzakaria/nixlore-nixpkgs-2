From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pls: init at 4.0.3
Date: Fri, 06 May 2022 16:24:34 +0000
Message-ID: <171814.r964886317@nixpkgs.nixlore.dev>
In-Reply-To: <171814@nixpkgs.nixlore.dev>
References: <171814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171814#pullrequestreview-964886317
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repo contains [tests](https://github.com/dhruvkb/pls/tree/main/tests). It's recommended to run them. At first glance it looks that [`pytestCheckHook`](https://github.com/dhruvkb/pls/blob/main/pyproject.toml#L27) could be used.
