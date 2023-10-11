From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] projecteur: patch udev rule
Date: Wed, 11 Oct 2023 20:14:26 +0000
Message-ID: <260492.c1758464640@nixpkgs.nixlore.dev>
In-Reply-To: <260492@nixpkgs.nixlore.dev>
References: <260492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260492#issuecomment-1758464640
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think the linked issue in my above comment https://github.com/systemd/systemd/issues/4288 suggests that using GROUP is not the way to go, however I am not an expert in udev rules and the documentation is lacking such that it might be good if someone more familiar with udev rules could give an opinion.
Did you also try removing the MODE it maybe that this confuses the TAG thing.
