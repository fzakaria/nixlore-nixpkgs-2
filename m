From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos 23.05 builds but won't boot
Date: Thu, 10 Aug 2023 12:34:26 +0000
Message-ID: <248293.c1673134341@nixpkgs.nixlore.dev>
In-Reply-To: <248293@nixpkgs.nixlore.dev>
References: <248293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248293#issuecomment-1673134341
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the plymouth message is a red herring caused by this: https://github.com/systemd/systemd/blob/9b5560f39c619a101044c152a85c6bd1b8978f3c/units/emergency.service.in#L22

It's got a `-` prefix so it's a non-issue. Just a slightly awkward quirk in systemd.
