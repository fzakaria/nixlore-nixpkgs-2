From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-devedition-unwrapped: do not require addons to be signed
Date: Thu, 13 Jul 2023 00:50:40 +0000
Message-ID: <242781.c1633381004@nixpkgs.nixlore.dev>
In-Reply-To: <242781@nixpkgs.nixlore.dev>
References: <242781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242781#issuecomment-1633381004
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tested installing an unsigned addon with the latest version?

Yes with v116 from `firefox-devedition`. Before, unsigned addons were not able to be installed at all, either manually or through policy, and any existing ones were disabled with no way to re-enable. Now with this change they can be installed just like the official builds.
