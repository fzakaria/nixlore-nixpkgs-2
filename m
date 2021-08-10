From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird: 78.13.0 -> 91.0 and use firefox expression
Date: Tue, 10 Aug 2021 00:09:22 +0000
Message-ID: <130116.c895633034@nixpkgs.nixlore.dev>
In-Reply-To: <130116@nixpkgs.nixlore.dev>
References: <130116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130116#issuecomment-895633034
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased this on top of master with the firefox 91 update.

Still todo in this PR:
- [x] remove some stuff from the wrapper that is unnecessecary for thunderbird -> diff the old and the new wrapper closure
- [x] add some stuff to the wrapper that is needed for full functionality (gpgme, gnupg)
- [x] wait for Thunderbird 91.0 to be released
