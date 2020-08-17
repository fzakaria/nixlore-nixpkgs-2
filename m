From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible: 2.9.12 -> 2.10.0; ansible_2_7: drop
Date: Mon, 17 Aug 2020 16:38:22 +0000
Message-ID: <95683.c674985943@nixpkgs.nixlore.dev>
In-Reply-To: <95683@nixpkgs.nixlore.dev>
References: <95683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95683#issuecomment-674985943
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to have been intentional: https://github.com/ansible/ansible/commit/2268a37d4d1ee93e7eb1b2eec656251f263adcf2#diff-2eeaed663bd0d25b7e608891384b7298

I would say, keep the 2.9 version in `python-modules` and use an overrideAttrs to create the `2_10` version. Until the related ansible packages have updated to using the latest ansible
