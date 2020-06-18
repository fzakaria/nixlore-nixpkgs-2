From: "Konubinix" <Konubinix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tanka: init at 0.10.0
Date: Thu, 18 Jun 2020 12:45:43 +0000
Message-ID: <90724.c645994133@nixpkgs.nixlore.dev>
In-Reply-To: <90724@nixpkgs.nixlore.dev>
References: <90724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90724#issuecomment-645994133
X-GitHub-Login: Konubinix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your feedback. I read the contributing guidelines and modified the commit accordingly :-).

It says the package must have a maintainer. Is not having a maintainer a no go for pushing tanka in nixpkgs?

About the dependencies, I used the output of vgo2nix without thinking much. I understand your point and will fix the commit by adding only the explicit dependencies. I am not familiar with Go either but looking at the generated deps.nix in nixpkgs, it appears that they indeed don't include dependencies of dependencies.

Thank you again for your time.
