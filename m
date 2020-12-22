From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutar: reproducible by default?
Date: Tue, 22 Dec 2020 12:04:44 +0000
Message-ID: <106643.c749507655@nixpkgs.nixlore.dev>
In-Reply-To: <106643@nixpkgs.nixlore.dev>
References: <106643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106643#issuecomment-749507655
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm almost tempted to patch gnutar to switch the default values when SOURCE_DATE_EPOCH is present. That should work in more cases, even when gnutar is invoked in some deep build script.
