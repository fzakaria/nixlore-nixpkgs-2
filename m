From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme.defaults.dnsProvider is not actually used as a default
Date: Mon, 04 May 2026 11:19:01 +0000
Message-ID: <210807.c4370601286@nixpkgs.nixlore.dev>
In-Reply-To: <210807@nixpkgs.nixlore.dev>
References: <210807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210807#issuecomment-4370601286
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sad to see this issue still exists without solution or even warning in 2026. I spent quite some time trying to find out why the DNS challenge isn't used, before I found this old issue.
It shouldn't be too hard to add a warning somewhere in cases where both `dnsProvider` and `acmeRoot` are set.
