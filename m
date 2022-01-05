From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TLP fails to find config
Date: Wed, 05 Jan 2022 16:47:02 +0000
Message-ID: <150672.c1005892858@nixpkgs.nixlore.dev>
In-Reply-To: <150672@nixpkgs.nixlore.dev>
References: <150672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150672#issuecomment-1005892858
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! Out of curiosity, what is the TLP package used for? Is it just implementation details of the service or does it serve a different purpose?

Yeah, the service definition uses the package. 

Generally you should not use packages for services in NixOS; use the proper service module instead.
