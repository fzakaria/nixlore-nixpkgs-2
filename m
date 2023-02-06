From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlay for redistributable + relocatable packages
Date: Mon, 06 Feb 2023 06:26:58 +0000
Message-ID: <214832.c1418581478@nixpkgs.nixlore.dev>
In-Reply-To: <214832@nixpkgs.nixlore.dev>
References: <214832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214832#issuecomment-1418581478
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently not all statically linked packages are redistributable and relocatable, and for users looking for those packages it can be confusing to navigate. An overlay separate from pkgsStatic can clarify this.

Could you give some examples of:

- What packages are good candidates for additional overrides/changes required to be redistributable and relocatable?
- What sort of changes are required for these packages to be redistributable/relocatable?
- Do you expect that this overlay would be hard to maintain?  (i.e. that it would require a lot of work to keep everything compiling)
