From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/make-disk-image.nix: support content mode and ownership
Date: Mon, 14 Dec 2020 20:14:33 +0000
Message-ID: <104292.c744683651@nixpkgs.nixlore.dev>
In-Reply-To: <104292@nixpkgs.nixlore.dev>
References: <104292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104292#issuecomment-744683651
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! This looks good to me otherwise, the only missing thing is ideally a test to ensure non-regression, though we could probably land as is anyway provided the current VM tests (eg. the openstack-image-* tests) pass, as they already test some previous parts of make-disk-image.

Feel free to let me know if you want to give up on adding a test to ensure non-regression, though that will mean this feature will be less stable than it could be :)

/status awaiting_changes
