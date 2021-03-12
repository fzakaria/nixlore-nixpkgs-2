From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.fourcolor: init at 1.2.3
Date: Fri, 12 Mar 2021 18:08:13 +0000
Message-ID: <116078.c797663869@nixpkgs.nixlore.dev>
In-Reply-To: <116078@nixpkgs.nixlore.dev>
References: <116078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116078#issuecomment-797663869
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is generally a good start: https://github.com/coq/opam-coq-archive/blob/master/released/packages/coq-fourcolor/coq-fourcolor.1.2.3/opam if there is nothing more tha mathcomp version constraints, then use the same as mathcomp. You could even drop the constraint on `coq` in this case... I guess
