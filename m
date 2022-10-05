From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: Fix systemd-{cryptenroll,cryptsetup} TPM2 and FIDO2 support (attempt #3)
Date: Wed, 05 Oct 2022 03:39:16 +0000
Message-ID: <189676.c1267891781@nixpkgs.nixlore.dev>
In-Reply-To: <189676@nixpkgs.nixlore.dev>
References: <189676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189676#issuecomment-1267891781
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small notes:
1. This "blocked" startup in such a way that the usual hidpi font didn't kick in until after I performed the auth.
2. I didn't see any prompt on screen, I just noticed the yubikey flashing at me.
3. By pulling this and adding a specialisation for this boot method, I ran into and fixed #194530

Otherwise it worked great, thanks!

(EDIT: sorry, this can be ignored, I missed the context that @oxalica clarifies in the next reply.)
