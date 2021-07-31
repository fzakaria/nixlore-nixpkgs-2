From: "AlexChalk" <AlexChalk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: console.font not applied; systemd-vconsole-setup fails
Date: Sat, 31 Jul 2021 14:38:34 +0000
Message-ID: <124170.c890358022@nixpkgs.nixlore.dev>
In-Reply-To: <124170@nixpkgs.nixlore.dev>
References: <124170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124170#issuecomment-890358022
X-GitHub-Login: AlexChalk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to fix this by setting `console.earlySetup = true`.
