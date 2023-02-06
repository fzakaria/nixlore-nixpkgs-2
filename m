From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvmaf: fix build for BSD
Date: Mon, 06 Feb 2023 06:33:12 +0000
Message-ID: <214786.c1418585513@nixpkgs.nixlore.dev>
In-Reply-To: <214786@nixpkgs.nixlore.dev>
References: <214786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214786#issuecomment-1418585513
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please, don't merge huge rebuilds directly to `master`, unless it's something very urgent like a critical security fix.  OfBorg's red labels are trying to stand out.

Now how to reapply... I suppose @alyssais should choose?  `staging` would certainly be OK, or it might go conditionally to `master`, or it would most likely be OK for `staging-next` tomorrow (as openssl will get updated in there).
