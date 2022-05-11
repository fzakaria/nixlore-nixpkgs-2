From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: breaks downstream derivations which edit wrappers
Date: Wed, 11 May 2022 19:19:30 +0000
Message-ID: <172592.c1124198944@nixpkgs.nixlore.dev>
In-Reply-To: <172592@nixpkgs.nixlore.dev>
References: <172592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172592#issuecomment-1124198944
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A similar issue came up with the firefox wrapper: https://github.com/NixOS/nixpkgs/pull/171985. Do you happen to know why exactly editing the wrapper is needed? How does discord decide where to look for its resources?
