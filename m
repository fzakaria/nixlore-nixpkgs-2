From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: use a cross-file instead of substituteInPlace
Date: Thu, 28 Jul 2022 09:24:38 +0000
Message-ID: <183191.c1197891683@nixpkgs.nixlore.dev>
In-Reply-To: <183191@nixpkgs.nixlore.dev>
References: <183191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183191#issuecomment-1197891683
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Certainly not applicable to all.  _Maybe_ applicable to all using `meson`, in which case it would most likely go into its setup hook.  EDIT: or maybe patch it in meson source/output or something.
