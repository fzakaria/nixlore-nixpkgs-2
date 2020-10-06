From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: Tighten deps
Date: Tue, 06 Oct 2020 08:41:27 +0000
Message-ID: <99401.c704122488@nixpkgs.nixlore.dev>
In-Reply-To: <99401@nixpkgs.nixlore.dev>
References: <99401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99401#issuecomment-704122488
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's more complex, I think it's better to keep an option in the expression itself, as it's less likely that a change will clash with those overrides.  

EDIT: though here it just switches defaults to other parameters (and `pname` which seems a nit).  Still, removing the parameter should be a separate commit and maybe even separate PR (doesn't seem important to me anyway).
