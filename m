From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A headless librsvg so servers/clis don't depend on NixOS environment.noXlibs
Date: Sat, 12 Jun 2021 09:47:32 +0000
Message-ID: <126611.c860029717@nixpkgs.nixlore.dev>
In-Reply-To: <126611@nixpkgs.nixlore.dev>
References: <126611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126611#issuecomment-860029717
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It reduces the runtime closure and would allow us to get rid of the incorrectly named `x11Support` flag.
