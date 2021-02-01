From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: remove references to dmd-bootstrap
Date: Mon, 01 Feb 2021 21:37:30 +0000
Message-ID: <111525.c771176322@nixpkgs.nixlore.dev>
In-Reply-To: <111525@nixpkgs.nixlore.dev>
References: <111525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111525#issuecomment-771176322
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the two observations were unrelated. Stripping was a potential alternative to remove-references-to, which is a rather heavy weight tool.

From experience, D adds its own source file references as part of the info in thrown exceptions. Not something that stripping takes care of.
