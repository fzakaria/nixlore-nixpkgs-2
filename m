From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: CoBang
Date: Mon, 06 Dec 2021 18:07:48 +0000
Message-ID: <149074.c987024931@nixpkgs.nixlore.dev>
In-Reply-To: <149074@nixpkgs.nixlore.dev>
References: <149074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149074#issuecomment-987024931
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some observations:

- Needs `single-version` and `kiss-headers`, and they are not packaged yet.
- As this uses `poetry.masonry.api`for building, it is probable `poetry-core` will give an issue, so `poetry` would be the way to go
- If someone can get this to build with meson, that would be cool. I got issues where it tries to build the flatpack (not necessary), but a patch could solve it.
