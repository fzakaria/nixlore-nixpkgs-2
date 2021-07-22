From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] petsc, p4est: strict dependencies
Date: Thu, 22 Jul 2021 11:34:46 +0000
Message-ID: <130156.c884844430@nixpkgs.nixlore.dev>
In-Reply-To: <130156@nixpkgs.nixlore.dev>
References: <130156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130156#issuecomment-884844430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OpenMPI requires OpenSSH, apparently as a native dep. Wondering whether it should not be a runtime dep, but I don't know how deeply it is compiled in.

I think we should wrap it instead to avoid adding it to multiple packages.
