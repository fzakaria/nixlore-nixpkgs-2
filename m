From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-session-manager-plugin: add "aarch64-darwin" support
Date: Thu, 03 Feb 2022 09:01:39 +0000
Message-ID: <146278.c1028757039@nixpkgs.nixlore.dev>
In-Reply-To: <146278@nixpkgs.nixlore.dev>
References: <146278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146278#issuecomment-1028757039
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That installs x86_64 binaries on aarch64-darwin systems, the binary still can be run with rosetta emulation. I assume that's better than nothing for macos users but doesn't look valid from nix point of view. 
@SuperSandro2000 So can we depend on that or that will be reverted?
@martinbaillie feature request for reference https://github.com/aws/session-manager-plugin/issues/9
