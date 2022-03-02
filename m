From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disallow declaring options named `config` and `options` (and others)
Date: Wed, 02 Mar 2022 14:36:53 +0000
Message-ID: <162398.c1057000439@nixpkgs.nixlore.dev>
In-Reply-To: <162398@nixpkgs.nixlore.dev>
References: <162398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162398#issuecomment-1057000439
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about the `settings` RFC and options inside there that are named upstream like this? Could this cause problems?

Yes. We should take care not to make it worse than the current situation, where the user can solve it by putting the settings in a `config`.
