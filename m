From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Fast nixos test eval
Date: Thu, 11 May 2023 17:00:51 +0000
Message-ID: <230523.c1544355885@nixpkgs.nixlore.dev>
In-Reply-To: <230523@nixpkgs.nixlore.dev>
References: <230523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230523#issuecomment-1544355885
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I think this is a breaking change technically. While I am fine with it, I feel like it should have some:

> You may experience that some tests cannot be run anymore with nix-build $test.nix, please use the qualified path in nixosTests, look into all-tests.nix to find it if necessary, some examples includes gitlab, etc.

message in the release notes for 23.05 if that's okay with you :).

(not this PR per se, but the PRs transforming the tests to use this)

Also, I know that manual mention it's not recommended to do this anymore, but we didn't really any warning / deprecation notice, so I think it is helpful to have extra redundancy on that.
