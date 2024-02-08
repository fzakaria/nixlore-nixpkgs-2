From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meta.mainProgram missing
Date: Thu, 08 Feb 2024 21:21:59 +0000
Message-ID: <219567.c1934953071@nixpkgs.nixlore.dev>
In-Reply-To: <219567@nixpkgs.nixlore.dev>
References: <219567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219567#issuecomment-1934953071
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it does not need to be set when it matches the package name

that no longer seems to be what the warning implies now:

> warning: getExe: Package "consul-alerts-0.6.0" does not have the meta.mainProgram attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Otherwise, if the package does not have a main program, or if you don't control its definition, use getExe' to specify the name to the program, such as lib.getExe' foo "bar".
