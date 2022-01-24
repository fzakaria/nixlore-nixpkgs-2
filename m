From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreswan: Fix ExecStopPost paths
Date: Mon, 24 Jan 2022 15:15:44 +0000
Message-ID: <156529.c1020207301@nixpkgs.nixlore.dev>
In-Reply-To: <156529@nixpkgs.nixlore.dev>
References: <156529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156529#issuecomment-1020207301
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you move the rule to line 74? We're already patching `ipsec.service` there.
