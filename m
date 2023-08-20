From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] connman: 1.41 -> 1.42
Date: Sun, 20 Aug 2023 15:19:52 +0000
Message-ID: <250222.c1685310435@nixpkgs.nixlore.dev>
In-Reply-To: <250222@nixpkgs.nixlore.dev>
References: <250222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250222#issuecomment-1685310435
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lf- Thanks for catching, fixed.
@bjornfor After discussing elsewhere further, I [removed the `finalAttrs` change](dda971204128c32b2a92a394f121cd6f1146bdc8..4cb6c96a7e1ce5cd36009313c46dee9d2eb2f0a8) as anyone overriding would need to provide the fetcher for `src` anyway (due to changed hash), therefore `finalAttrs` provides no benefit here in terms of overriding. Remaining changes have been split as requested.
