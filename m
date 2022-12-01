From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: Remmina fails to connect RDP over TLS
Date: Thu, 01 Dec 2022 19:03:49 +0000
Message-ID: <203976.c1334218045@nixpkgs.nixlore.dev>
In-Reply-To: <203976@nixpkgs.nixlore.dev>
References: <203976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203976#issuecomment-1334218045
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems related to the OpenSSL bump, since forcing `openssl = openssl_1_1;` in the freerdp callPackage gets it to work.
