From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2022-02-22
Date: Mon, 28 Feb 2022 07:20:43 +0000
Message-ID: <161366.c1053960802@nixpkgs.nixlore.dev>
In-Reply-To: <161366@nixpkgs.nixlore.dev>
References: <161366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161366#issuecomment-1053960802
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I see nothing easy.  The closest would be to introduce a new tag (like we have `big-parallel` and others).  That would need actions both on the build-farm side and nixpkgs, and I _think_ it would also cause complications to people building locally.

These weeks we're in transient state when the physical mac-minis are being moved.  I only see a single non-M1 machine active.
