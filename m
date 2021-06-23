From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-21.05] nettle: 3.7.2 -> 3.7.3
Date: Wed, 23 Jun 2021 18:30:47 +0000
Message-ID: <126770.c867066018@nixpkgs.nixlore.dev>
In-Reply-To: <126770@nixpkgs.nixlore.dev>
References: <126770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126770#issuecomment-867066018
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bugzilla.redhat.com/show_bug.cgi?id=1967983

> Multiple issues were found with Nettle's RSA decryption functions. These can be triggered by providing manipulated ciphertext and could lead to application crash and denial of service.

CVE-2021-3580
