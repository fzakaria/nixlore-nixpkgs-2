From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: reusable assertions
Date: Tue, 20 Jun 2023 11:15:38 +0000
Message-ID: <207187.c1598584868@nixpkgs.nixlore.dev>
In-Reply-To: <207187@nixpkgs.nixlore.dev>
References: <207187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207187#issuecomment-1598584868
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Removing them from `config` means that we'll have no way (as of yet) to retrieve them for independent evaluation.

What do you mean? `evalModules` returns both the `_module`-free `config` and `_module` separately.
