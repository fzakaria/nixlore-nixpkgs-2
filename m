From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: keep $ORIGIN in Runpaths?
Date: Sat, 08 Apr 2023 12:10:52 +0000
Message-ID: <225240.c1500878818@nixpkgs.nixlore.dev>
In-Reply-To: <225240@nixpkgs.nixlore.dev>
References: <225240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225240#issuecomment-1500878818
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming we start appending `$ORIGIN`, what happens when symlink we cuda libraries into another location? E.g. `symlinkJoin`, `buildFHSUserEnv` (`/lib`), and `/run/opengl-driver/lib`
