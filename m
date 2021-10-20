From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable Nvidia GBM patches for Sway
Date: Wed, 20 Oct 2021 18:56:06 +0000
Message-ID: <142234.c947948348@nixpkgs.nixlore.dev>
In-Reply-To: <142234@nixpkgs.nixlore.dev>
References: <142234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142234#issuecomment-947948348
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's already `programs.sway.extraOptions` (NixOS) and `extraOptions` (wrapper). That should be enough as Nvidia is unsupported (except nouveau).
