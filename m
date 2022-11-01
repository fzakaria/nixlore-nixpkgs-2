From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireshark: 3.6.5 -> 4.0.1
Date: Tue, 01 Nov 2022 08:45:14 +0000
Message-ID: <198120.c1298222106@nixpkgs.nixlore.dev>
In-Reply-To: <198120@nixpkgs.nixlore.dev>
References: <198120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198120#issuecomment-1298222106
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi @esclear,
I did actually overwrite the `src` of wireshark first in `pyshark`. This would've been my suggestion, too. Then I saw you created a PR with a fix upstream, so I just applied it.
Please see https://github.com/NixOS/nixpkgs/commit/052b3b3d96e7ee9ce54e9f1d4d17c7a22793e14a
