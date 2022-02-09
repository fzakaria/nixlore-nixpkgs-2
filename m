From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: fix packages.json.br for tarball
Date: Wed, 09 Feb 2022 13:46:15 +0000
Message-ID: <158548.c1033777938@nixpkgs.nixlore.dev>
In-Reply-To: <158548@nixpkgs.nixlore.dev>
References: <158548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158548#issuecomment-1033777938
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  [These lines](https://repology.org/log/10555479) look fishy to me:
>       > ERROR: dropping, no position recorded in meta
>       
>       
>       Their increase seems a regression against 21.11, at least.  I don't get why missing position is an error really.
>       So, if someone has time to look into this...

From what I can tell, most of those packages don't have the standard `meta = { homepage, licenses, maintainers, description }`
