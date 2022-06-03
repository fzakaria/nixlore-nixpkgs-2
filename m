From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyqt6: init
Date: Fri, 03 Jun 2022 00:01:19 +0000
Message-ID: <175510.c1145456741@nixpkgs.nixlore.dev>
In-Reply-To: <175510@nixpkgs.nixlore.dev>
References: <175510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175510#issuecomment-1145456741
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I gave #174306 a shot as it seems like a much cleaner solution, but even by explicitly setting the `Data` and `ArchData` paths to the `dev` output, it still fails to find the spec files, which _doesn't_ happen with my copy hack, so something must be missing :thinking: 

I confirmed that the paths were changed by setting the `NIXOS_QT_CONF_DEBUG=1`
