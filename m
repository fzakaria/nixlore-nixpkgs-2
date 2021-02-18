From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Fix DRM_AMD_DC_DCN for >=5.11
Date: Thu, 18 Feb 2021 15:01:42 +0000
Message-ID: <113601.r593303835@nixpkgs.nixlore.dev>
In-Reply-To: <113601@nixpkgs.nixlore.dev>
References: <113601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113601#pullrequestreview-593303835
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MetaDark You were right, we do _not_ need the DCN option explicitly, it defaults to on in 5.11. :)
