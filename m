From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTest: pass attrs via simpleTest/makeTest
Date: Wed, 05 Jul 2023 13:47:57 +0000
Message-ID: <241676.c1621798532@nixpkgs.nixlore.dev>
In-Reply-To: <241676@nixpkgs.nixlore.dev>
References: <241676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241676#issuecomment-1621798532
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTest` is a bit weird. Instead we could recommend [`runNixOSTest`](https://nixos.org/manual/nixpkgs/stable/#tester-runNixOSTest).
