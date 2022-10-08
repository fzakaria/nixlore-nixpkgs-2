From: "Baitinq" <Baitinq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH host key changing on every boot
Date: Sat, 08 Oct 2022 14:06:09 +0000
Message-ID: <195073.c1272328150@nixpkgs.nixlore.dev>
In-Reply-To: <195073@nixpkgs.nixlore.dev>
References: <195073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195073#issuecomment-1272328150
X-GitHub-Login: Baitinq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @rapenne-s @mweinelt , yes my / is a tmpfs. I figured this might be part of the issue but this doesnt happen on any other hosts which also have a tmpfs / (https://github.com/baitinq/nixos-config).

Do you have any idea of what could cause this different behaviour?

EDIT: My other hosts are running on nixpkgs unstable, maybe this could cause the change in behaviour?
