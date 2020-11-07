From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Sat, 07 Nov 2020 14:01:44 +0000
Message-ID: <102613.c723449967@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#issuecomment-723449967
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced a warning message that also suggests how the code should look.

Is there a better name than `requiredPythonModules`? First thing I would ask when I see it is "required for what"?

Maybe also worth adding a note that it may be tempting to use the file in `$out/nix-support/` to get rid of `requiredPythonModules` altogether, however, at that point you lose the separation between build-time and run-time dependencies, and end up with the current situation.
