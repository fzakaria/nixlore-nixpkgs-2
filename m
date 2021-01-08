From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement GRUB_SAVEDEFAULT and GRUB_DEFAULT=saved options
Date: Fri, 08 Jan 2021 13:21:34 +0000
Message-ID: <108206.c756752716@nixpkgs.nixlore.dev>
In-Reply-To: <108206@nixpkgs.nixlore.dev>
References: <108206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108206#issuecomment-756752716
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  thus duplicating the work of upstream grub maintainers

NixOS takes this approach indeed. It prefers to generate the GRUB files directly instead of relying on GRUB generating tools.
