From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] fontconfig_210: mark as insecure
Date: Sat, 11 Jul 2020 12:17:35 +0000
Message-ID: <92921.c657055093@nixpkgs.nixlore.dev>
In-Reply-To: <92921@nixpkgs.nixlore.dev>
References: <92921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92921#issuecomment-657055093
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the package is used to generate the default `/etc/fonts/fonts.conf`, perhaps even on nixpkgs master... so at the very least we should make sure that keeps working without needing the insecure overrides.
