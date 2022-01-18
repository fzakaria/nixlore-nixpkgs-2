From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.24.0 -> 0.24.1
Date: Tue, 18 Jan 2022 21:20:32 +0000
Message-ID: <155523.c1015843727@nixpkgs.nixlore.dev>
In-Reply-To: <155523@nixpkgs.nixlore.dev>
References: <155523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155523#issuecomment-1015843727
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of now we are not shipping the man pages.
It requires adding `gtk-doc` + `libxslt` (for xsltproc) + `docbook_xsl` to `nativeBuildInputs`.
Is there potential problems to have `p11-kit` depend on those?

There is 3 man pages:
* https://www.mankier.com/1/trust
* https://www.mankier.com/5/pkcs11.conf
* https://www.mankier.com/8/p11-kit
