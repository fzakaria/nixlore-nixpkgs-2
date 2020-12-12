From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailspring started to fail to launch
Date: Sat, 12 Dec 2020 11:36:05 +0000
Message-ID: <106732.c743743086@nixpkgs.nixlore.dev>
In-Reply-To: <106732@nixpkgs.nixlore.dev>
References: <106732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106732#issuecomment-743743086
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Narrowed it down to: https://github.com/NixOS/nixpkgs/compare/308a20b39c1..ff90abd5dd3 which implies that some change that went into staging in https://github.com/NixOS/nixpkgs/pull/105584 broke it :(.
