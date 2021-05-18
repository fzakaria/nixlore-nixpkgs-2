From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phosh: Fix PAM configuration
Date: Tue, 18 May 2021 03:57:42 +0000
Message-ID: <123448.c842806136@nixpkgs.nixlore.dev>
In-Reply-To: <123448@nixpkgs.nixlore.dev>
References: <123448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123448#issuecomment-842806136
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified with:

```nix
{
  security.pam.services.phosh = lib.mkForce {};
}
```

In my system configuration.

Fails to unlock with a bogus PIN. And, importantly, unlocks on right PIN.
