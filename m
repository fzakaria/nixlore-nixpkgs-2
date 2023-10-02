From: "zoedsoupe" <zoedsoupe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erlang and elixir broken on macOS Sonoma
Date: Mon, 02 Oct 2023 21:28:19 +0000
Message-ID: <257880.c1743793345@nixpkgs.nixlore.dev>
In-Reply-To: <257880@nixpkgs.nixlore.dev>
References: <257880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257880#issuecomment-1743793345
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i just noticed that R26 is in nixpkgs now, that one seems to work nicely.

Indeed! however some packages doesn’t support R26 for now, like `elixir-ls`, making impossible to use it. Workaround for now is to disable jit on the erlang build step 😕
