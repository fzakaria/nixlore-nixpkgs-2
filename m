From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager should include netcat-openbsd into its env
Date: Tue, 26 Jul 2022 13:32:26 +0000
Message-ID: <180806.c1195489820@nixpkgs.nixlore.dev>
In-Reply-To: <180806@nixpkgs.nixlore.dev>
References: <180806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180806#issuecomment-1195489820
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both `netcat` and `netcat-openbsd` do support -U but `netcat-gnu` does not. Since this needs to be available on the remote machine, we should add this to the `virtualisation.libvirtd` module.
