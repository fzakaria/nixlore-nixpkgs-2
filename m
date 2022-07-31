From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode.PowerShell: init at 2022.7.2
Date: Sun, 31 Jul 2022 14:17:42 +0000
Message-ID: <182817.c1200434378@nixpkgs.nixlore.dev>
In-Reply-To: <182817@nixpkgs.nixlore.dev>
References: <182817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182817#issuecomment-1200434378
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhoriguchi The package is erroring as:
`error: undefined variable 'maintainers'`
Likely, either you have forgotten `with lib;` in meta or you should add `lib.` to maintainers.
Certify to build the package after every change.
