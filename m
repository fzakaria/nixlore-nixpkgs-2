From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq_kernel: init at 1.6.0
Date: Thu, 08 Dec 2022 04:30:27 +0000
Message-ID: <171202.c1341985028@nixpkgs.nixlore.dev>
In-Reply-To: <171202@nixpkgs.nixlore.dev>
References: <171202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171202#issuecomment-1341985028
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha I figured it out, based on the bullet point about `extraInstallFlags` here: https://nixos.org/manual/nixpkgs/stable/#coq-packages-attribute-sets-coqpackages.

Just pushed a commit adding a `definitionWithPackages` function.
