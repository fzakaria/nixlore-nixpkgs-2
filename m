From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: 3.57 -> 3.59
Date: Sun, 15 Nov 2020 07:40:33 +0000
Message-ID: <100765.c727529475@nixpkgs.nixlore.dev>
In-Reply-To: <100765@nixpkgs.nixlore.dev>
References: <100765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100765#issuecomment-727529475
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we'll have to downgrade nss for 78?  (for FF ESR and TB)  Upstream apparently means 78 to be used with 3.53.x: https://developer.mozilla.org/en-US/docs/Mozilla/Projects/NSS/NSS_Releases

I expect 73 to be OK with 3.58 (and maybe even 3.59); it's scheduled for release in two days.
