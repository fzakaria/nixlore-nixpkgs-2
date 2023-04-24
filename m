From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.relay: init at 0.6.3
Date: Mon, 24 Apr 2023 20:31:54 +0000
Message-ID: <227753.c1520789102@nixpkgs.nixlore.dev>
In-Reply-To: <227753@nixpkgs.nixlore.dev>
References: <227753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227753#issuecomment-1520789102
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to use `fetchurl`, not `builtins.fetchurl`. The latter will fetch at evaluation time just like all the other fetchers from Nix `builtins`.
