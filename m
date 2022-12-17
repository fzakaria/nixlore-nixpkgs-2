From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firewall reload on NixOS upgrade kills networking
Date: Sat, 17 Dec 2022 11:55:58 +0000
Message-ID: <201614.c1356225316@nixpkgs.nixlore.dev>
In-Reply-To: <201614@nixpkgs.nixlore.dev>
References: <201614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201614#issuecomment-1356225316
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's the default behavior for podman when setting up port redirects, but I agree, we can't have it running around breaking firewalls.

As a workaround I'll try to move Podman to a NixOS container, where the firewall is much simpler.
