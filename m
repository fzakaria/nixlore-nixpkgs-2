From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wkhtmltopdf: unbreak on darwin
Date: Wed, 13 Jul 2022 06:19:47 +0000
Message-ID: <180669.c1182812583@nixpkgs.nixlore.dev>
In-Reply-To: <180669@nixpkgs.nixlore.dev>
References: <180669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180669#issuecomment-1182812583
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Result of `nixpkgs-review pr 180669` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 
> 2 packages marked as broken and skipped:
> * odoo
> * wkhtmltopdf

This is due to qt broken, will be fixed by #180327.
