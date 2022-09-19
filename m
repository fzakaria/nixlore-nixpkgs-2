From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustc.x86_64-darwin` presumably failing on M1 machines
Date: Mon, 19 Sep 2022 15:31:27 +0000
Message-ID: <162137.c1251184868@nixpkgs.nixlore.dev>
In-Reply-To: <162137@nixpkgs.nixlore.dev>
References: <162137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162137#issuecomment-1251184868
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This (still) happens whenever the x86_64-darwin build is done through emulation on aarch64-darwin.  Over longer term, Hydra won't have native x86_64-darwin builders.  (It has none working at this very moment, but some may come back for a while.)
