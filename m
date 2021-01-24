From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: add option to use p11-kit
Date: Sun, 24 Jan 2021 13:44:37 +0000
Message-ID: <96763.c766350562@nixpkgs.nixlore.dev>
In-Reply-To: <96763@nixpkgs.nixlore.dev>
References: <96763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96763#issuecomment-766350562
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wow, the integration test is awesome. Thanks for that!

Thank you!

I have fixed the conflict (stdenv.lib -> lib change) and rebased. I tested again `nixosTests.firefox`, `nixosTests.chromium` and `nixosTests.custom-ca` and everything still looks ok. I'll try merge it now.
