From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix Shell returns arm64 processor architecture on M1 Mac
Date: Thu, 02 Dec 2021 14:45:18 +0000
Message-ID: <147914.c984693218@nixpkgs.nixlore.dev>
In-Reply-To: <147914@nixpkgs.nixlore.dev>
References: <147914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147914#issuecomment-984693218
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My [fix](https://github.com/sqlcipher/sqlcipher/pull/414) for [SQLCipher](https://github.com/sqlcipher/sqlcipher) was rejected. Seems to me like this needs to be fixed in the Nix shell itself and how it reports the processor architecture.

Based on contributions in https://github.com/NixOS/nixpkgs/issues/95903 I'm going to ping @domenkozar and @Kloenk.
