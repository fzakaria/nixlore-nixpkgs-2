From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Backport account rate limit fixes and tmpfile removal
Date: Sun, 14 Feb 2021 13:45:33 +0000
Message-ID: <112145.c778780219@nixpkgs.nixlore.dev>
In-Reply-To: <112145@nixpkgs.nixlore.dev>
References: <112145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112145#issuecomment-778780219
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there is a `tmpfile` rule for something inside `.well-known` but `.well-known` doesn't exist then `.well-known` will automatically be created and owned by `root`. Not sure if relevant, just thought I would mention because many people don't realize this. 🤷‍♂️
