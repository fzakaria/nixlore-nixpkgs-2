From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] db: fix build on Darwin and clang 16
Date: Wed, 05 Jul 2023 13:56:33 +0000
Message-ID: <241178.c1621815298@nixpkgs.nixlore.dev>
In-Reply-To: <241178@nixpkgs.nixlore.dev>
References: <241178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241178#issuecomment-1621815298
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to remove `subversion` as well as its dependencies (`cyrus_sasl`, `db`, `openldap`, `serf`) from bootstrap, if no other packages depend on them?
