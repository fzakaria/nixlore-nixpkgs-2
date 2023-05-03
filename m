From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages: add aliases
Date: Wed, 03 May 2023 10:38:48 +0000
Message-ID: <229639.c1532803466@nixpkgs.nixlore.dev>
In-Reply-To: <229639@nixpkgs.nixlore.dev>
References: <229639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229639#issuecomment-1532803466
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought it would also be checking for [`allowAliases`](https://nixos.org/manual/nixpkgs/stable/#opt-allowAliases) to be enabled, and throwing an error only if it was not set. But I don't really know if that's common practice.
