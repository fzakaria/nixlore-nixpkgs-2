From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: Remmina fails to connect RDP over TLS
Date: Fri, 09 Jun 2023 17:25:33 +0000
Message-ID: <203976.c1584915214@nixpkgs.nixlore.dev>
In-Reply-To: <203976@nixpkgs.nixlore.dev>
References: <203976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203976#issuecomment-1584915214
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is starting to hurt a little more with the pending deprecation of OpenSSL v1.1.1 and subsequent marking of the package as insecure.

I might try and see if patching the cert files works
