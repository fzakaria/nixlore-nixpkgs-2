From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php/generic: Allow to extend PHP_INI_SCAN_DIR
Date: Mon, 21 Jun 2021 13:22:20 +0000
Message-ID: <125405.c865029458@nixpkgs.nixlore.dev>
In-Reply-To: <125405@nixpkgs.nixlore.dev>
References: <125405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125405#issuecomment-865029458
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For stable a hack would be fine, but it's not the first time the need for a "deduplicated prepend" in makeWrapper comes up. Perl even has a setup hook to do the deduplication...
