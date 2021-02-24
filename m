From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl_3_2: init at 3.2.5, libressl_3_1: 3.1.4 -> 3.1.5
Date: Wed, 24 Feb 2021 01:09:43 +0000
Message-ID: <101510.c784655432@nixpkgs.nixlore.dev>
In-Reply-To: <101510@nixpkgs.nixlore.dev>
References: <101510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101510#issuecomment-784655432
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LibreSSL 3.2.4 reverts the certificate verification code, so the regression pointed out by @sdier should be gone. I am preparing 3.2 + 3.1 versions to merge this security-related changes before the 21.05 release.
Spin-off PRs from the feedbacks on this PR: https://github.com/NixOS/nixpkgs/pull/114159 https://github.com/NixOS/nixpkgs/pull/114176 https://github.com/NixOS/nixpkgs/pull/114180
