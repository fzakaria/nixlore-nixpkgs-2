From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make pkgsStatic set "static" argument to true
Date: Wed, 26 Aug 2020 13:52:19 +0000
Message-ID: <96223.c680893349@nixpkgs.nixlore.dev>
In-Reply-To: <96223@nixpkgs.nixlore.dev>
References: <96223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96223#issuecomment-680893349
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that works very well in practice.  Many build tools assume they both reside in the same directory, it's more difficult for _you_ to choose which is used, etc.  EDIT: most notably, `pkgconfig` allows different options for static and non-static but libdir is common.
