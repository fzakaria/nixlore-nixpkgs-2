From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensmtpd: add a setgid wrapper for smtpctl
Date: Wed, 10 Jun 2020 13:01:38 +0000
Message-ID: <89962.c641990992@nixpkgs.nixlore.dev>
In-Reply-To: <89962@nixpkgs.nixlore.dev>
References: <89962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89962#issuecomment-641990992
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, thank you! For the record and potential future people looking at this PR, even though we usually don't use `rec` to allow proper overriding, I agree that here the usage, while not mandatory, is legitimate to me.

@ofborg build nixosTests.opensmtpd
