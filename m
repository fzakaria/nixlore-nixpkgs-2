From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk 17
Date: Wed, 15 Sep 2021 23:56:38 +0000
Message-ID: <137956.c920469732@nixpkgs.nixlore.dev>
In-Reply-To: <137956@nixpkgs.nixlore.dev>
References: <137956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137956#issuecomment-920469732
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aliases aren't great, as updating nixpkgs would mean (in this case) going from JDK 11 to JDK 17, which is likely to break something. We already have `openjdk${version}` attrs which can be used to "pin" to a specific JDK release.
