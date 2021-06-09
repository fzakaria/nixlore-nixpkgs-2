From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Move CompCert into coqPackages.
Date: Wed, 09 Jun 2021 10:37:12 +0000
Message-ID: <126214.c857585399@nixpkgs.nixlore.dev>
In-Reply-To: <126214@nixpkgs.nixlore.dev>
References: <126214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126214#issuecomment-857585399
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CompCert 3.8+ includes a new `-use-external-MenhirLib` configure option which we do not use in the derivation. This might be what makes the compilation pass for these versions.
