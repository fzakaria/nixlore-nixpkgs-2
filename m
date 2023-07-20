From: "skvadrik" <skvadrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2c: 3.0 -> 3.1
Date: Thu, 20 Jul 2023 17:09:27 +0000
Message-ID: <244427.c1644287546@nixpkgs.nixlore.dev>
In-Reply-To: <244427@nixpkgs.nixlore.dev>
References: <244427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244427#issuecomment-1644287546
X-GitHub-Login: skvadrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /cc @skvadrik to keep me honest.

That is correct, lexers and parsers are rebuilt just before the release by [this script](https://github.com/skvadrik/re2c/blob/master/build/__distcheck.sh#L21) using the common 2-stage process, and the updated files are committed as part of the [release commit](https://github.com/skvadrik/re2c/commit/ece4bb76e39db7071d5dd374d166008d5f982c3f).
