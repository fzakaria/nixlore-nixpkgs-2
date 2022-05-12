From: "sengaya" <sengaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.ansible-lint: 6.0.2 -> 6.2.1
Date: Thu, 12 May 2022 06:52:04 +0000
Message-ID: <172564.c1124600949@nixpkgs.nixlore.dev>
In-Reply-To: <172564@nixpkgs.nixlore.dev>
References: <172564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172564#issuecomment-1124600949
X-GitHub-Login: sengaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We are not using that file because the version pins are not working for our packaging. https://github.com/ansible/ansible-lint/blob/v6.1.0/setup.cfg is relevant for the package.

oh, right, I misinterpret the output... thanks. I got the same error message like in the automatic tests:
`ERROR: Could not find a version that satisfies the requirement pytest (from ansible-lint) (from versions: none)`
