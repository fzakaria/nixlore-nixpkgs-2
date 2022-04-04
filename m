From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building Python 2 packages with Meson might fail
Date: Mon, 04 Apr 2022 18:25:08 +0000
Message-ID: <167216.c1087874510@nixpkgs.nixlore.dev>
In-Reply-To: <167216@nixpkgs.nixlore.dev>
References: <167216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167216#issuecomment-1087874510
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really sure how to fix it, other than by wrapping Meson with `--set PYTHONPATH ""`. That might break third party meson modules, thought I do not think we have any packaged.
