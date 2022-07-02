From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pygobject3: fix build when cross-compiling
Date: Sat, 02 Jul 2022 13:50:45 +0000
Message-ID: <179891.c1172901654@nixpkgs.nixlore.dev>
In-Reply-To: <179891@nixpkgs.nixlore.dev>
References: <179891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179891#issuecomment-1172901654
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does it fail? There are no `checkInputs` or other inputs conditional on cross so I would expect all dependency checks to pass.

Also, this causes a mass rebuild so the target needs to be switched to the staging branch.
