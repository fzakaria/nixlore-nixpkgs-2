From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/make-disk-image.nix: support content mode and ownership
Date: Mon, 21 Dec 2020 18:09:36 +0000
Message-ID: <104292.r556569716@nixpkgs.nixlore.dev>
In-Reply-To: <104292@nixpkgs.nixlore.dev>
References: <104292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104292#pullrequestreview-556569716
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Basing the test on the ec2 test infrastructure is perfectly good! Going to restart ofborg as it looks like the aarch64 test failed due to a machine being rebooted or similar

@GrahamcOfBorg build nixosTests.image-contents

Reviewed-by: Ekleog <Ekleog@users.noreply.github.com>
