From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix certificate validation on Fedora/RHEL
Date: Thu, 18 Nov 2021 21:53:42 +0000
Message-ID: <146545.c973302621@nixpkgs.nixlore.dev>
In-Reply-To: <146545@nixpkgs.nixlore.dev>
References: <146545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146545#issuecomment-973302621
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested practically every browser and the validation is working everywhere.
There's only openssl/libressl left: they don't support PKCS #11 and have a single hardcoded location, so I don't think it's possible to make them work on all distributions.
