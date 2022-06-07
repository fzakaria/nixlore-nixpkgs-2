From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: sbsign warns about gaps in the section table and Secure Boot fails
Date: Tue, 07 Jun 2022 18:52:29 +0000
Message-ID: <176584.c1149045040@nixpkgs.nixlore.dev>
In-Reply-To: <176584@nixpkgs.nixlore.dev>
References: <176584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176584#issuecomment-1149045040
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, signature verification works with this patch (and only with this patch). Hardware is Dell XPS 13 9310.

See also https://github.com/hmenke/nixos-modules/commit/4cb46f0a670b30149ae1caeded22d7ca12163749
