From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/acme: Backport account missing fixes
Date: Mon, 11 Jan 2021 19:21:51 +0000
Message-ID: <107769.c758167937@nixpkgs.nixlore.dev>
In-Reply-To: <107769@nixpkgs.nixlore.dev>
References: <107769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107769#issuecomment-758167937
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JWS verification error is being tracked in #101445, and I just discovered a graceful fix (see [here](https://github.com/NixOS/nixpkgs/issues/101445#issuecomment-758165083)). Please check that your account key is not corrupt first, and that its modify time is close to the account.json, as it will help us investigate this issue further.

As for the not registered error - if you are able to reproduce it (aka run one of the services and still get the same error) then please send me the contents of the same folders as last time.
