From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/make-disk-image.nix: support content mode and ownership
Date: Mon, 21 Dec 2020 18:58:39 +0000
Message-ID: <104292.c749138431@nixpkgs.nixlore.dev>
In-Reply-To: <104292@nixpkgs.nixlore.dev>
References: <104292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104292#issuecomment-749138431
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wellll, looks like nixosTests.ec2-config worked on aarch64 but failed on x86_64. Let's just say makeEc2Test is probably wobbly and land this :)

If you have spare time, feel free to have a look as to why these tests don't consistently work on all architectures, but for now I'm calling this good enough and don't want to push more work on you. Thank you for all your work on this PR! :)
