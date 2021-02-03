From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surface-control: init at 0.3.1-1
Date: Wed, 03 Feb 2021 09:13:24 +0000
Message-ID: <111690.r582143418@nixpkgs.nixlore.dev>
In-Reply-To: <111690@nixpkgs.nixlore.dev>
References: <111690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111690#pullrequestreview-582143418
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for contributing to nixpkgs :+1: 

The program generates completion files during the build:

https://github.com/linux-surface/surface-control/blob/4ae4afab421e2bd8cac652072adba5203bc5d07a/build.rs#L13

It would be nice if they are installed too. You can use `installShellFiles` to install them, see the hooks section of the nixpkgs manual:

https://nixos.org/manual/nixpkgs/stable/#ssec-setup-hooks
