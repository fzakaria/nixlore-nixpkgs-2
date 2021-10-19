From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitlbee-plugins: use runCommandLocal instead of mkDerivation
Date: Tue, 19 Oct 2021 20:05:34 +0000
Message-ID: <134899.c947064591@nixpkgs.nixlore.dev>
In-Reply-To: <134899@nixpkgs.nixlore.dev>
References: <134899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134899#issuecomment-947064591
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply
I built `bitlbee-plugins [ bitlbee-facebook ]`both before and after the patch, `sha256sum /nix/store/[...]-bitlbee-plugins/lib/bitlbee/*` showed the exact same hashes for both
We should be fine without more extensive testing
