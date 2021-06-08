From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: check for targetPlatform.linker to determine if gold is available
Date: Tue, 08 Jun 2021 17:16:19 +0000
Message-ID: <126205.c856948540@nixpkgs.nixlore.dev>
In-Reply-To: <126205@nixpkgs.nixlore.dev>
References: <126205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126205#issuecomment-856948540
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`linker == "gold"` would be gold is the default linker *everywhere*, which hasn't been set up yet. I think you want to change the conditions so it's that or what we we've got, so "use gold if gold is the default, or bfd is the default and these other conditions are met".
