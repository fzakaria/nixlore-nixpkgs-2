From: "limon" <limon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt config script: "cp: not replacing" fatal error
Date: Thu, 08 Jun 2023 04:40:34 +0000
Message-ID: <236501.c1581881098@nixpkgs.nixlore.dev>
In-Reply-To: <236501@nixpkgs.nixlore.dev>
References: <236501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236501#issuecomment-1581881098
X-GitHub-Login: limon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in libvirtd-config-start script
`cp -npd /nix/store/1iz21c6wfxqyp69lc1gral0x245sr7mj-libvirt-9.2.0/var/lib/$i /var/lib/$i`
cp -n cause it exits with an error
