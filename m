From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostapd: possible regression in the NixOS module
Date: Sat, 22 Jul 2023 01:53:42 +0000
Message-ID: <244376.c1646376383@nixpkgs.nixlore.dev>
In-Reply-To: <244376@nixpkgs.nixlore.dev>
References: <244376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244376#issuecomment-1646376383
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't look like it is trying to use an `AF_XXXX` that is outside of the `RestrictAddressFamily` so not sure why this is failing
