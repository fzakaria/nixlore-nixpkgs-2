From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-07-06
Date: Mon, 10 Jul 2023 06:35:41 +0000
Message-ID: <241951.c1628328851@nixpkgs.nixlore.dev>
In-Reply-To: <241951@nixpkgs.nixlore.dev>
References: <241951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241951#issuecomment-1628328851
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I suppose we'll need to make this `staging-next` cycle longer.  The `icu` problem breaks at least a couple hundred darwin builds and on linux we fail initrd and installer.
- [x] `util-linux` fallout
  https://github.com/NixOS/nixpkgs/pull/242647
