From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot_fts_xapian: 1.4.9 -> 1.4.11
Date: Sun, 11 Jul 2021 16:27:19 +0000
Message-ID: <129939.c877828331@nixpkgs.nixlore.dev>
In-Reply-To: <129939@nixpkgs.nixlore.dev>
References: <129939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129939#issuecomment-877828331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @symphorien is it ok nowadays to use SRI hashes in Nixpkgs? And in that case isn't `hash =` preferred? I can't find a policy about this on the Nixpkgs manual, but I was once told to avoid SRI hash for better backward compatibility. If you didn't already know, you could convert with:
> 
> ```
> $ nix hash to-base32 sha256-HPmS2Z1PIEM9fc6EerCEigQJg5BK/115zOW2uxFqjP0=
> 1zccd88vpdp5riwmvzsaj21hj14ahjq7m16fglyl682gkpcr5y8w
> ```

No supported version of nixpkgs uses a nix version which can't deal with sri hashes. It is fine to use both at this time.
