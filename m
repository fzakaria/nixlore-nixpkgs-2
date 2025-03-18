From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Tue, 18 Mar 2025 12:22:20 +0000
Message-ID: <234651.c2733029365@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-2733029365
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should manually backport all of these PRs. Without these, new package PRs changing to finalAttrs will break eval.

After a night to sleep on it, I agree. I've done so in https://github.com/NixOS/nixpkgs/pull/390950. Please take a look. It was not so difficult.
