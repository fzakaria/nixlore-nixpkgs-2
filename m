From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/searx: declarative configuration
Date: Mon, 02 Nov 2020 00:41:12 +0000
Message-ID: <101849.c720181029@nixpkgs.nixlore.dev>
In-Reply-To: <101849@nixpkgs.nixlore.dev>
References: <101849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101849#issuecomment-720181029
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get the right merging behavior by making `engines` an attrset and casting some `jq` spells.
Also added a test and documentation.
