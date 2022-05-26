From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stage-1: Fix library path in libraries, fix ZFS mount options
Date: Thu, 26 May 2022 20:03:58 +0000
Message-ID: <172707.r986723538@nixpkgs.nixlore.dev>
In-Reply-To: <172707@nixpkgs.nixlore.dev>
References: <172707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172707#pullrequestreview-986723538
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems good to me. But I'd like to see some of the NixOS tests run to make sure this doesn't break anything. I'm not sure which ones would be the right ones to test though. Also, can you measure how the size of initrd changes with the inclusion of util-linux's mount?
