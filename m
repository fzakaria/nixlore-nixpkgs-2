From: "colin-arnott-xero" <colin-arnott-xero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golangci-lint shells out to go
Date: Thu, 24 Nov 2022 10:44:18 +0000
Message-ID: <202592.c1326272423@nixpkgs.nixlore.dev>
In-Reply-To: <202592@nixpkgs.nixlore.dev>
References: <202592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202592#issuecomment-1326272423
X-GitHub-Login: colin-arnott-xero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

counterpoint, what if two of my tools need different versions of go? this is the reason that while building python packages, you get eighty different versions of the rust compiler. I agree it is not optimal, but it is how I though I understood nix worked.

asking this differently, why is shelling out somehow fundamentally different to linking against a shared library. those are not "required" at compile time either. we could just load them dynamically too?

also, I have successfully merged changes like this to other tools that shell out, so this seemed non-controversial: #198048
