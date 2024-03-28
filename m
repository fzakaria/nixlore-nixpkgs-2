From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gfal2: init at 2.22.2; gfal2-python: init at 1.12.2; gfal2-util: init at 1.8.1
Date: Thu, 28 Mar 2024 01:50:59 +0000
Message-ID: <200100.c2024256347@nixpkgs.nixlore.dev>
In-Reply-To: <200100@nixpkgs.nixlore.dev>
References: <200100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200100#issuecomment-2024256347
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let's see if we could make it work on Darwin.
> 
> @ofborg build gfal2.tests.gfal2-minimal

A lot of [compilation error](https://logs.ofborg.org/?key=nixos/nixpkgs.200100&attempt_id=2b420511-6000-45e6-a89f-607cc2a571c6) is generated even without any gfal2 plug-ins. Set `meta.platform` to `linux` as I don't have a Mac device to debug it.
