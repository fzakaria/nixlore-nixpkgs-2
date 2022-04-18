From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.enaml: 0.14.1 -> 0.15.0
Date: Mon, 18 Apr 2022 12:15:52 +0000
Message-ID: <169181.c1101353529@nixpkgs.nixlore.dev>
In-Reply-To: <169181@nixpkgs.nixlore.dev>
References: <169181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169181#issuecomment-1101353529
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, 0.15 has `/lib/python3.9/site-packages/enaml-0.0.0.dist-info` vs previously `/lib/python3.9/site-packages/enaml-0.14.1.dist-info`. Looks like that was due to the switch to setuptools-scm (probably in https://github.com/nucleic/enaml/commit/7158ae310c1902da85f710736bca60922244071b?), applied one of the suggestions from https://github.com/NixOS/nixpkgs/issues/41136
