From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime text 4: cannot save files that require sudo (gksudo and pkexec not found)
Date: Fri, 31 Mar 2023 15:57:54 +0000
Message-ID: <224074.c1492187310@nixpkgs.nixlore.dev>
In-Reply-To: <224074@nixpkgs.nixlore.dev>
References: <224074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224074#issuecomment-1492187310
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the error messages says, you need `pkexec`. That is expected to be installed by any XDG compliant desktop environment. If you are rolling your own, do you have `security.polkit.enable = true`?
