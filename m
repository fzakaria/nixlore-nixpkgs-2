From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.thefuzz: init at 0.19.0
Date: Wed, 04 Jan 2023 21:04:37 +0000
Message-ID: <209085.r1236472323@nixpkgs.nixlore.dev>
In-Reply-To: <209085@nixpkgs.nixlore.dev>
References: <209085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209085#pullrequestreview-1236472323
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first glance it doesn't look like that the renaming will be handled by PyPI as the  `fuzzywuzzy` module is not pointing to `thefuzz`.

We could handle it with an alias for us but that would not really help. With 0.19.0 the imports changed.
