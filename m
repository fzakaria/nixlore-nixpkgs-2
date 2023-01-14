From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: `ensure`-style options in NixOS modules
Date: Sat, 14 Jan 2023 14:41:33 +0000
Message-ID: <206467.c1382756696@nixpkgs.nixlore.dev>
In-Reply-To: <206467@nixpkgs.nixlore.dev>
References: <206467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206467#issuecomment-1382756696
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to the `allowUnfree` setting there could be something like `allowScriptedState` to opt-in or out of this behaviour.
This could be a good central place to make users aware & understand the risks of using `ensure`-style & similar options, especially if we decide to make this setting opt-in in the future.
