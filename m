From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: Fix AMD APU for Prime Sync
Date: Tue, 01 Feb 2022 04:10:33 +0000
Message-ID: <153091.c1026460626@nixpkgs.nixlore.dev>
In-Reply-To: <153091@nixpkgs.nixlore.dev>
References: <153091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153091#issuecomment-1026460626
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I were to rewrite some of the nvidia module so that specifying nvidiaBusId, intelBusId, and amdgpuBusId is unnecessary would that be considered useful/good to others? It appears that Xorg config has a way to configure without requiring the busIDs.

This would be great! Reduces ability to configure it incorrectly and allows sharing configs between devices without needing to check the pci bus ids on that specific device.
