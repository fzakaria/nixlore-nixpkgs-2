From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: Fix #154775, add test
Date: Fri, 14 Jan 2022 11:57:22 +0000
Message-ID: <154791.c1013057161@nixpkgs.nixlore.dev>
In-Reply-To: <154791@nixpkgs.nixlore.dev>
References: <154791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154791#issuecomment-1013057161
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't that solve all issues of validation, since it will be set if the user does not change it and removing is also not possible without explicitly setting a default value to null or {} in the cfg.settings?

No. If you have `mutableSettings = true` and change these settings in the WebUI, they'd be overwritten by the set default value even though the user changed a setting and wants it to be kept.
