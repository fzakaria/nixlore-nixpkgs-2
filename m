From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NSD DNSSec broken after BIND 9.18.0
Date: Wed, 20 Apr 2022 15:06:27 +0000
Message-ID: <169442.c1104042647@nixpkgs.nixlore.dev>
In-Reply-To: <169442@nixpkgs.nixlore.dev>
References: <169442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169442#issuecomment-1104042647
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report. Using the archived `dnssec-keymgr` repo isn’t good either. NLnet Labs has published their own tool for managing keys called LDNS. I will remove bind tools in favor of this. My registrar does not support DNSSec :( so you will have to test everything once it is done.
