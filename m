From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam/mixRelease: default stripDebug to false due to frequent runtime errors
Date: Tue, 16 May 2023 05:56:38 +0000
Message-ID: <232107.r1427772632@nixpkgs.nixlore.dev>
In-Reply-To: <232107@nixpkgs.nixlore.dev>
References: <232107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232107#pullrequestreview-1427772632
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tried to build using `--system aarch64-linux` in a binfmt emulated environment, I got `qemu` related errors there, and assume that this is not related to your changes but a general problem with erlang in qemu.

I am fine with the changes and the overal reasoning behind it.

Reviewed-by: NobbZ <NobbZ@users.noreply.github.com>
