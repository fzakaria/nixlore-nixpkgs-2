From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 86.0.4240.183 -> 86.0.4240.193
Date: Thu, 14 Jan 2021 15:13:29 +0000
Message-ID: <103294.c760259828@nixpkgs.nixlore.dev>
In-Reply-To: <103294@nixpkgs.nixlore.dev>
References: <103294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103294#issuecomment-760259828
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mh yeah I think it'd make sense to use `9.needs: port to stable` and `8.has: port to stable` as a method to communicate the state of a PR regarding its backports. They way I read them is that you only should add `has port to stable` if the commits actually landed in `staging-20.09` or `release-20.09`. This way we can easily detect if a backport was forgotten.

But I'm actually not absolutely sure how it is commonly understood. I opened https://github.com/NixOS/nixpkgs/pull/109263 to document the semantics as I think would make sense.

:+1: for better backport automation.
