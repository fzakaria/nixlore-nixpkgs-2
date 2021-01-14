From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] usbguard: 0.7.8 -> 1.0.0
Date: Thu, 14 Jan 2021 19:20:04 +0000
Message-ID: <109296.r568546895@nixpkgs.nixlore.dev>
In-Reply-To: <109296@nixpkgs.nixlore.dev>
References: <109296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109296#pullrequestreview-568546895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

line 55:

  ++ lib.optional libgcrypt
  ++ lib.optional libsodium;

line 64:

  ++ lib.optional "--with-crypto-library=gcrypt"
  ++ lib.optional "--with-crypto-library=sodium";
