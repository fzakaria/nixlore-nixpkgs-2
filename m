From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entwine: init at unstable-2022-08-03
Date: Fri, 02 Sep 2022 16:08:49 +0000
Message-ID: <189479.c1235676517@nixpkgs.nixlore.dev>
In-Reply-To: <189479@nixpkgs.nixlore.dev>
References: <189479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189479#issuecomment-1235676517
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @qbit Perhaps it does run on Mac, but I don't have one to test with.

Tested. It hits `libe57format` which is not supported. So i think keeping it as linux only for now makes sense.
