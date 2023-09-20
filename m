From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentofu: init at v1.6.0-alpha1
Date: Wed, 20 Sep 2023 15:30:56 +0000
Message-ID: <256307.c1727959929@nixpkgs.nixlore.dev>
In-Reply-To: <256307@nixpkgs.nixlore.dev>
References: <256307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256307#issuecomment-1727959929
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OpenTofu is a fork of Terraform pre-BSL, so the package is pretty similar to the Terraform one with names swapped around.

It seems that `opentofu` can be packaged with `terraform.overrideAttrs ...`? That way, maintainers don't have to review hundreds of lines of code.

> Happy to take this further if needed but given the current state of opentofu I felt this was probably? okay. That said, I did remove the existing Terraform maintainers as well, but am happy to re-add them if they're good with maintaining opentofu as well.

Probably tag some of them in this PR?

> Opentofu is not yet tagged with a version so I've opted to go with the latest commit at the time of creation.

Use `version = "unstable-2023-XX-XX"`, according to [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming).
