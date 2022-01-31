From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{jitsi-meet,prosody}: Support JWT authentication in Jitsi
Date: Mon, 31 Jan 2022 18:16:25 +0000
Message-ID: <152890.r868233036@nixpkgs.nixlore.dev>
In-Reply-To: <152890@nixpkgs.nixlore.dev>
References: <152890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152890#pullrequestreview-868233036
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Reviewing the prosody side only:

We should remove any jitsi mention from the default prosody derivation.

As it is, this PR will enable the jitsi-meet extensions to the stock prosody NixOS module.
