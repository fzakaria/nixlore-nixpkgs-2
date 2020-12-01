From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.pki.caCertificateBlacklist is broken
Date: Tue, 01 Dec 2020 09:40:28 +0000
Message-ID: <93230.c736354859@nixpkgs.nixlore.dev>
In-Reply-To: <93230@nixpkgs.nixlore.dev>
References: <93230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93230#issuecomment-736354859
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

certdata2pem.py isn't compatible with Python 3, it seems. We'll need to update or carry a patch.
