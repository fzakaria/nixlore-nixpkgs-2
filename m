From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VMware guest additions support for aarch64
Date: Fri, 07 Jul 2023 18:58:08 +0000
Message-ID: <147650.c1625901049@nixpkgs.nixlore.dev>
In-Reply-To: <147650@nixpkgs.nixlore.dev>
References: <147650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147650#issuecomment-1625901049
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ThorbenJ that's a module that comes with the kernel and not vmware. It looks like it's not supported under non-x86 architectures: https://cateee.net/lkddb/web-lkddb/VMWARE_PVSCSI.html so we should remove it from the module if not on x86
