From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: fix APNG support
Date: Sat, 19 Jun 2021 16:54:46 +0000
Message-ID: <127426.c864435757@nixpkgs.nixlore.dev>
In-Reply-To: <127426@nixpkgs.nixlore.dev>
References: <127426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127426#issuecomment-864435757
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

firefox/thunderbird need(ed) it.  I suppose distros use embedded libpng for them; for us it's mainly the question of defaults.  The library isn't large (268K du size for me), so the resulting duplication shouldn't be painful.  Overall I don't know if it can cause some issues elsewhere.
