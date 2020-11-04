From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Wed, 04 Nov 2020 05:14:16 +0000
Message-ID: <102613.c721516147@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#issuecomment-721516147
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for notifying me.
It would be nice if backwards incompatible changes like this would be discoverable, so that tools like mach-nix can operate on different versions of nixpkgs. Right now one could check for the existence of `python3.pkgs.computeRequiredPythonModules` to see if the new API needs to be used or not.
Though, it would be nicer if the version of nixpkgs' python-API would be versioned and that version was discoverable.
