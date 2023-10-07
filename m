From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indilib: fix udev rules
Date: Sat, 07 Oct 2023 18:40:27 +0000
Message-ID: <258667.c1751791511@nixpkgs.nixlore.dev>
In-Reply-To: <258667@nixpkgs.nixlore.dev>
References: <258667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258667#issuecomment-1751791511
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests fail (it builds fine) with `C++ exception with description "Bind to /tmp/fakedriver-test: Address already in use" thrown in the test body.` This fails for indilib, where nothing should have changed for darwin. The cmake flags were modified for the firmware derivation, so this should not affect indilib. I have no darwin machine to test, but this seems to me like a spurious failure, not like it was caused by this change.
