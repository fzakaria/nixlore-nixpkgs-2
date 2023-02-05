From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovftool: 4.4.1-16812187 -> 4.5.0-20459872
Date: Sun, 05 Feb 2023 04:24:01 +0000
Message-ID: <214663.c1416919343@nixpkgs.nixlore.dev>
In-Reply-To: <214663@nixpkgs.nixlore.dev>
References: <214663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214663#issuecomment-1416919343
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 214663` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ovftool

Tested it with a local OVA that I generally convert to OVF for a certain process. Worked fine.
```
[nix-shell:~/.cache/nixpkgs-review/pr-214663-1]$ ./results/ovftool/bin/ovftool --overwrite --lax ~/Packer/builds/vmware/test/20230106-001.ov{a,f}
Opening OVA source: /home/albino/Packer/builds/vmware/test/20230106-001.ova
Opening OVF target: /home/albino/Packer/builds/vmware/test/20230106-001.ovf
Writing OVF package: /home/albino/Packer/builds/vmware/test/20230106-001.ovf
Transfer Completed
Warning:
 - No supported manifest(sha1, sha256, sha512) entry found for: '20230106-001-disk001.vmdk'.
 - No manifest file found.
Completed successfully
```
