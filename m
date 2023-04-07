From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Set up XDG Base Directory environment variables
Date: Fri, 07 Apr 2023 00:59:26 +0000
Message-ID: <224525.c1499803116@nixpkgs.nixlore.dev>
In-Reply-To: <224525@nixpkgs.nixlore.dev>
References: <224525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224525#issuecomment-1499803116
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, I would be in favour of a more user friendly option to set these variables. There are already options like `xdg.portal`, `xdg.mime`, etc. so something like `xdg.directories` would be ideal.

Those other options are required to have a XDG compliant system. But you should never need to set those variables unless you want to override the defaults so having the option under `xdg` namespace feels dirty. At best, you could name it `xdg.setBasedirEnvironmentVariablesToDefaultValuesForNoncompliantApps`.
