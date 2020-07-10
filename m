From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing is broken in stable
Date: Fri, 10 Jul 2020 11:17:43 +0000
Message-ID: <92271.c656623121@nixpkgs.nixlore.dev>
In-Reply-To: <92271@nixpkgs.nixlore.dev>
References: <92271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92271#issuecomment-656623121
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus I'm not saying you can't, but some problems seem to creep up once in a while when people do that. I'm trying to find a few conversations that have discussed this, but can only find one reference at the moment: https://github.com/NixOS/nixpkgs/pull/65078#discussion_r305577473

If a service is going to be running as a regular user conceptually it just makes more sense to run as a user service or home manager module. So can the `services.syncthing.declarative.*` options be ported to home manager?
