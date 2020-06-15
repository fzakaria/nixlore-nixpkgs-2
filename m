From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-notes: Amend note about image compression
Date: Mon, 15 Jun 2020 08:40:54 +0000
Message-ID: <90391.c643989956@nixpkgs.nixlore.dev>
In-Reply-To: <90391@nixpkgs.nixlore.dev>
References: <90391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90391#issuecomment-643989956
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was unsure whether to state that the iso images are not compressed by default.

I think it would be a good idea. Maybe this would work?
``` html
<para>SD images are now compressed by default using <literal>zstd</literal>. The compression for ISO images has also been changed to <literal>zstd</literal>, but ISO images are still not compressed by default.</para>
```
