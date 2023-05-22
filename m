From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Password hashes from mkpasswd result in unusable passwords
Date: Mon, 22 May 2023 09:22:41 +0000
Message-ID: <136104.c1556866380@nixpkgs.nixlore.dev>
In-Reply-To: <136104@nixpkgs.nixlore.dev>
References: <136104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136104#issuecomment-1556866380
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR is now merged, and the manual no longer suggests `-m sha-512`. Does that mean this issue can now be closed, or is there more left to do?

We indeed now support all hashes that libxcrypt supports with 23.05 and thus this issue can be closed. Thanks.
