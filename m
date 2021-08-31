From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible-lint: 5.0.8 -> 5.1.2
Date: Tue, 31 Aug 2021 01:48:25 +0000
Message-ID: <136190.c908830486@nixpkgs.nixlore.dev>
In-Reply-To: <136190@nixpkgs.nixlore.dev>
References: <136190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136190#issuecomment-908830486
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable the tests that require network access. The other tests are failing with `internal-error: the role 'test-role' was not found in [...]` and I'd rather look for a fix than simply disable those.
