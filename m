From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wg-quick: added support for configuration files
Date: Thu, 19 May 2022 13:53:46 +0000
Message-ID: <171155.c1131722764@nixpkgs.nixlore.dev>
In-Reply-To: <171155@nixpkgs.nixlore.dev>
References: <171155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171155#issuecomment-1131722764
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No they don’t get copied, as these config values are just strings. They get interpreted in runtime, not in eval time.
