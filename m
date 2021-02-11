From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 11 Feb 2021 08:10:31 +0000
Message-ID: <105026.c777266213@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-777266213
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* https://github.com/bobrik/nixpkgs/commit/6cb1fdfb47316ddf3ff91e300d7c25526c0095d0 fixes `darwin.file_cmds` by adding a missing dependency
* https://github.com/bobrik/nixpkgs/commit/c2d6ee0bf0a55ce42ff50eb37c094d0d14687b0c fixes `lldb_11` by backporting an upstream patch (https://github.com/llvm/llvm-project/commit/1fdec59bffc11ae37eb51a1b9869f0696bfd5312)

Hydra seems kind of slow at scheduling builds: all m1 macs are idle, yet there are thousands of jobs in the queue.

![image](https://user-images.githubusercontent.com/89186/107613529-5ad8fd00-6bfd-11eb-8450-6101f7bba6ed.png)

![image](https://user-images.githubusercontent.com/89186/107613569-73e1ae00-6bfd-11eb-8aa9-1e95fabda6f7.png)
