From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.installer.*: disable documentation
Date: Sun, 15 Jan 2023 16:21:26 +0000
Message-ID: <210930.c1383191977@nixpkgs.nixlore.dev>
In-Reply-To: <210930@nixpkgs.nixlore.dev>
References: <210930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210930#issuecomment-1383191977
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What prompts my asking is that I was testing an ISO image on a VPS earlier (I know, I should use QEMU...) and 1 GB turned out not to be enough RAM for the default configuration. Come to think of it, it's weird that the manual even got built, since it's supposed to be included in the ISO image so it should just have been copied from the local store...
