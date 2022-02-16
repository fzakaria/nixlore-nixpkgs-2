From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] MoltenVK: init at 1.1.7
Date: Wed, 16 Feb 2022 22:40:45 +0000
Message-ID: <158534.c1042379879@nixpkgs.nixlore.dev>
In-Reply-To: <158534@nixpkgs.nixlore.dev>
References: <158534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158534#issuecomment-1042379879
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed an update per the feedback from @Ralith. It removes `the propagatedBuildInputs` and specifies the `SYSCONFDIR ` as `{darwin.moltenvk}/share`.
