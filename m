From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmlsec: fix build on macOS
Date: Tue, 27 Oct 2020 14:27:33 +0000
Message-ID: <101319.c717282424@nixpkgs.nixlore.dev>
In-Reply-To: <101319@nixpkgs.nixlore.dev>
References: <101319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101319#issuecomment-717282424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run on darwin:

Result of `nixpkgs-review pr 101319` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- bareos
- krunner-pass

  1 package failed to build:

- python37Packages.pysaml2

  5 packages built:

- matrix-synapse
- oathToolkit
- passExtensions.pass-otp
- python38Packages.pysaml2
- xmlsec
