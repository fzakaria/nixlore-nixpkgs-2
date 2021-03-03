From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-c-io: depend on Security.framework on darwin
Date: Wed, 03 Mar 2021 01:04:59 +0000
Message-ID: <114814.c789344435@nixpkgs.nixlore.dev>
In-Reply-To: <114814@nixpkgs.nixlore.dev>
References: <114814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114814#issuecomment-789344435
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have confirmed that this is needed because aws-c-io currently can not be configured (without patching) to use OpenSSL on Darwin: it uses darwinssl from its Security library.
