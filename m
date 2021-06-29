From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fava doesn't build on unstable
Date: Tue, 29 Jun 2021 10:06:27 +0000
Message-ID: <128570.c870459902@nixpkgs.nixlore.dev>
In-Reply-To: <128570@nixpkgs.nixlore.dev>
References: <128570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128570#issuecomment-870459902
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `packageOverrides` in the expression for `fava` to pin `flask` and `jinja2` to compatible versions.
