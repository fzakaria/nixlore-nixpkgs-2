From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Add xdg-utils/bin to PATH
Date: Fri, 18 Feb 2022 10:21:44 +0000
Message-ID: <160462.c1044281993@nixpkgs.nixlore.dev>
In-Reply-To: <160462@nixpkgs.nixlore.dev>
References: <160462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160462#issuecomment-1044281993
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jtojnar One issue I see is that `xdg-open` may not be sufficient (...)
> That is why I would rather add NixOS documentation on how to configure your system to be “XDG compliant” (even though there is not any concrete thing). We could even add a XDG base module but then I am not sure people would want to enable it.

That's a fair and valid point you raise. For the sake of my own understanding though (and honestly not for the sake of arguing for this specific PR), how do you square that with the `hermetically sealed apps` part of Nix's philosophy?
