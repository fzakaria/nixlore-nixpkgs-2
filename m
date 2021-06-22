From: "pkern" <pkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prometheus regex substitutions have to be escaped
Date: Tue, 22 Jun 2021 15:42:37 +0000
Message-ID: <126083.c866100046@nixpkgs.nixlore.dev>
In-Reply-To: <126083@nixpkgs.nixlore.dev>
References: <126083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126083#issuecomment-866100046
X-GitHub-Login: pkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that's unfortunate and clearly unintended. It looks like there's no way to limit substitution with `envsubst` either, e.g. limit it to `${}` or specific variables. :(
