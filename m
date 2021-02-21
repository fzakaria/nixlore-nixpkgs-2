From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installer: fixup sd-card folder move from #110827
Date: Sun, 21 Feb 2021 21:00:57 +0000
Message-ID: <113944.r594880210@nixpkgs.nixlore.dev>
In-Reply-To: <113944@nixpkgs.nixlore.dev>
References: <113944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113944#pullrequestreview-594880210
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Congruent with the docs

> On images where the installation media also becomes an installation target,
  copying over <literal>configuration.nix</literal> should be disabled by
  setting <literal>installer.cloneConfig</literal> to <literal>false</literal>.
  For example, this is done in <literal>sd-image-aarch64.nix</literal>.

Reviewed-by: roberth <roberth@users.noreply.github.com>
