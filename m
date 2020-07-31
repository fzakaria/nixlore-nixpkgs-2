From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdhomerun-config-gui: init at 20200521
Date: Fri, 31 Jul 2020 06:56:04 +0000
Message-ID: <94254.c666963019@nixpkgs.nixlore.dev>
In-Reply-To: <94254@nixpkgs.nixlore.dev>
References: <94254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94254#issuecomment-666963019
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee 
It builds now BUT there's an issue with detecting hdhomerun tuners on the local network. Apparently this also applies to libhdhomerun.

When having "libhdhomerun" installed on Arch and running "hdhomerun_config discover" whereas with NixOS nothing happens.
Do I need to allow something for "libhdhomerun" to be able to detect devices on the local network?
