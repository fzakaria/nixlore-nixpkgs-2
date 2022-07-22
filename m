From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyopenssl fails to build on aarch64-darwin
Date: Fri, 22 Jul 2022 14:00:15 +0000
Message-ID: <175875.c1192606332@nixpkgs.nixlore.dev>
In-Reply-To: <175875@nixpkgs.nixlore.dev>
References: <175875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175875#issuecomment-1192606332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need to keep this none actionable issue open. We removed the biggest pyopenssl usages across the python package set and upstream didn't fix this in the last 3 years and I doubt it will be fixed anytime soon.

My call is to close this issue because there is nothing we can do here except remove pyopenssl where it is optional.
