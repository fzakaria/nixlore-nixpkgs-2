From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: build with openssl 3.0
Date: Wed, 19 Oct 2022 10:50:31 +0000
Message-ID: <196685.c1283808594@nixpkgs.nixlore.dev>
In-Reply-To: <196685@nixpkgs.nixlore.dev>
References: <196685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196685#issuecomment-1283808594
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Speaking of krb5, it depends on openldap and cyrus_sasl, which is also pinned on openssl_1_1, you may like to look into them as well.
