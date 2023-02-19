From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer: always specify either --with-suid or --without-suid build flag
Date: Sun, 19 Feb 2023 08:59:06 +0000
Message-ID: <216428.c1435929788@nixpkgs.nixlore.dev>
In-Reply-To: <216428@nixpkgs.nixlore.dev>
References: <216428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216428#issuecomment-1435929788
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The purpose is to be able to just override `enableSuid` to enable / disable SUID support. This functionality is currently used by the `programs.singularity` NixOS module.

Just rewrited the Nix expression, the comment and the PR text to make it more readable.
