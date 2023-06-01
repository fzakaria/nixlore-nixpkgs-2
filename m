From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.1.0-alpha.11 -> 1.1.0-alpha.12
Date: Thu, 01 Jun 2023 10:35:40 +0000
Message-ID: <229309.c1571789111@nixpkgs.nixlore.dev>
In-Reply-To: <229309@nixpkgs.nixlore.dev>
References: <229309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229309#issuecomment-1571789111
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Replaced vendored cpu-opt-level patch with a fetchpatch of the version that went upstream
- Moved all tests into subtests
- Squashed Ryan's fix into the test update change
- Mention co-authors everywhere
- Rebased onto master
