From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: ignore openssl 3 deprecation warnings
Date: Wed, 31 Aug 2022 16:01:26 +0000
Message-ID: <189126.c1233130279@nixpkgs.nixlore.dev>
In-Reply-To: <189126@nixpkgs.nixlore.dev>
References: <189126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189126#issuecomment-1233130279
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At a quick glance, upstream [solved](https://github.com/aws/aws-sdk-cpp/issues/1582) this in >= 1.9.308, so update might be another option, but I have no idea how fragile this package is.   EDIT: anyway, ignoring this looks perfectly fine for us, as they're just deprecations, meant for developers of the package.
