From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [22.05] firefox-{,bin-}unwrapped: 105.0.3 -> 106.0; firefox-esr-102-unwrapped: 102.3.0esr -> 102.4.0esr
Date: Tue, 18 Oct 2022 18:09:30 +0000
Message-ID: <196618.c1282810185@nixpkgs.nixlore.dev>
In-Reply-To: <196618@nixpkgs.nixlore.dev>
References: <196618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196618#issuecomment-1282810185
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option was added in version 2.0.0: https://github.com/mozilla/dump_syms/releases/tag/v2.0.0
so we'll need to backport that one (possibly as non-default version).
