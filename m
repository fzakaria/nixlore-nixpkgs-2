From: "exzombie" <exzombie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd 250.9 causes loopback to lose addresses when resuming from suspend
Date: Tue, 07 Feb 2023 17:15:25 +0000
Message-ID: <214767.c1421137896@nixpkgs.nixlore.dev>
In-Reply-To: <214767@nixpkgs.nixlore.dev>
References: <214767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214767#issuecomment-1421137896
X-GitHub-Login: exzombie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I thought it was still on 250 because release notes mention that version.

I did a quick test and it appears that upgrading to NixOS 22.11 resolves this issue. Upgrading is an acceptable solution for me as I was planning to do it soonish anyway, I'm just waiting for the right opportunity to go through the whole of release notes. But 22.05 is supposed to be supported for a while yet; do you plan to backport a newer systemd? I could perhaps test a later release from the 250 series, even though I'm not looking forward to rebuilding webkitgtk again ;)
