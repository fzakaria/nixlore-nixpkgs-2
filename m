From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing is broken in stable
Date: Thu, 09 Jul 2020 18:53:17 +0000
Message-ID: <92271.c656294009@nixpkgs.nixlore.dev>
In-Reply-To: <92271@nixpkgs.nixlore.dev>
References: <92271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92271#issuecomment-656294009
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is a home-manager service, but it lacks the very cool `services.syncthing.declarative.*` feature.
What is actually the problem with running systemd-services as normal users? I do this actually often, since I'm unhappy I can't depend on system services with user services.
