From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sublime4 failed to build , caused by openssl_1_1 being marked insecure
Date: Sat, 24 Jun 2023 18:34:34 +0000
Message-ID: <239615.c1605679876@nixpkgs.nixlore.dev>
In-Reply-To: <239615@nixpkgs.nixlore.dev>
References: <239615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239615#issuecomment-1605679876
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is normal. Sublime Text currently does not work properly without OpenSSL 1.1, see https://github.com/sublimehq/sublime_text/issues/5984. Unfortunately, due to OpenSSL 1.1 support interval ending too early for NixOS, we have decided to mark it insecure prematurely. But OpenSSL 1.1 still receives security support so you can safely allow it as described in the error message.
