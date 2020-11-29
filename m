From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird, firefox, firefox-esr: set big-parallel
Date: Sun, 29 Nov 2020 09:36:20 +0000
Message-ID: <105345.c735366910@nixpkgs.nixlore.dev>
In-Reply-To: <105345@nixpkgs.nixlore.dev>
References: <105345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105345#issuecomment-735366910
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤔 yes, we might try that.  Though it probably makes most sense to keep this the same also in firefoxPackages.

People wanting to build themselves may notice this, as they'd have to explicitly set the feature on (some of) their machines.  I don't see that as a significant down-side, as these builds really are expensive.
