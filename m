From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry-plugin-up: init at 0.2.1
Date: Wed, 01 Feb 2023 06:58:38 +0000
Message-ID: <211231.c1411553224@nixpkgs.nixlore.dev>
In-Reply-To: <211231@nixpkgs.nixlore.dev>
References: <211231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211231#issuecomment-1411553224
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reason I went with a double wrapper here is mostly to avoid rebuilding poetry itself, which is not _particularly_ slow but also kinda slow.

That does make sense indeed. I guess I could copy the double wrapper in my approach if that's preferred.
I still think having `poetry.plugins` is a bit cleaner and makes sure all plugins use the same versions of all Python packages.
