From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monero: 0.17.1.1 -> 0.17.1.3
Date: Mon, 09 Nov 2020 13:44:07 +0000
Message-ID: <103208.c724021938@nixpkgs.nixlore.dev>
In-Reply-To: <103208@nixpkgs.nixlore.dev>
References: <103208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103208#issuecomment-724021938
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj Can you please have a look? When I build `monero-gui` it fails with `File name too long` because a very-very long path is passed to cc1plus. `monero` builds fine
