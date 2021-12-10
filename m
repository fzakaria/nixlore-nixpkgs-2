From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ddclient.service no longer accepts configFile
Date: Fri, 10 Dec 2021 10:28:58 +0000
Message-ID: <149519.c990823927@nixpkgs.nixlore.dev>
In-Reply-To: <149519@nixpkgs.nixlore.dev>
References: <149519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149519#issuecomment-990823927
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am also using the configuration with explicit settings in the service file as newAM instead of the configuration file. I've tried with the ddclient from nixpkgs-unstable, which has the permission fixes (contains the `install --mode=0400` in the `ExecPreStart` script of the ddclient systemd serive), but it doesn't fix the issue. The issue seems more rooted in the fact, that `/run/ddclient` does not exist. If i execute the `ExecPreStart` script manually:

Ah sorry, just realised that this change has been **reverted** by [8eb814e964bb89e7f996258803626d5d1aa54726](https://github.com/NixOS/nixpkgs/commit/8eb814e964bb89e7f996258803626d5d1aa54726)
