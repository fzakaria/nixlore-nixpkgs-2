From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: append $ORIGIN to runpaths
Date: Thu, 13 Apr 2023 00:59:12 +0000
Message-ID: <225955.c1506162220@nixpkgs.nixlore.dev>
In-Reply-To: <225955@nixpkgs.nixlore.dev>
References: <225955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225955#issuecomment-1506162220
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, maybe we only want that behaviour for the shared libraries, not for executables? It probably doesn't hurt having that for executables too, only it's messier
