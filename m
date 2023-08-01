From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailcatcher: 0.7.1 -> 1.0.0.beta1
Date: Tue, 01 Aug 2023 16:52:35 +0000
Message-ID: <203942.c1660734311@nixpkgs.nixlore.dev>
In-Reply-To: <203942@nixpkgs.nixlore.dev>
References: <203942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203942#issuecomment-1660734311
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thenonameguy I think this can be closed. Mailcatcher is working again on darwin (both x86_64 and aarch64) and the async version adds nothing to the user except not being dependent from `eventmachine`.

The async version will eventually land in mailcatcher upstream (according to author: https://github.com/sj26/mailcatcher/pull/546#issuecomment-1657034858 ) but in the meantime you can publish this derivation in NUR or as a flake.
