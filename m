From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: fix build on darwin
Date: Thu, 24 Sep 2020 08:35:41 +0000
Message-ID: <98609.c698202046@nixpkgs.nixlore.dev>
In-Reply-To: <98609@nixpkgs.nixlore.dev>
References: <98609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98609#issuecomment-698202046
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let me know if there's a clearer way to achieve this.

Adding `null` attribute doesn't cause a rebuild, so using that with `if` is probably a bit more readable, but I don't mind either.
