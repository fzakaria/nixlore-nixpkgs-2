From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: improve configFile creation
Date: Wed, 02 Nov 2022 13:19:30 +0000
Message-ID: <156547.c1300395979@nixpkgs.nixlore.dev>
In-Reply-To: <156547@nixpkgs.nixlore.dev>
References: <156547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156547#issuecomment-1300395979
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might need a closer look, as these assertions in combination with default values break non-declarative setups. This PR might also conflict with #198691 (and might be rendered obsolete by #176701)
