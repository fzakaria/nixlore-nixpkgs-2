From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Tue, 10 Nov 2020 16:04:05 +0000
Message-ID: <102613.c724798726@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#issuecomment-724798726
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra is evaluating this PR at https://hydra.nixos.org/jobset/nixpkgs/python-unstable. If that looks OK, we need to make a dedicated job evaluating the whole of Nixpkgs. As soon as that is OK, we rebase it onto the latest staging-next and have it in staging-next the cycle after.
