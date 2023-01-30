From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add a bunch of riscv-related packages
Date: Mon, 30 Jan 2023 22:40:52 +0000
Message-ID: <213222.c1409472178@nixpkgs.nixlore.dev>
In-Reply-To: <213222@nixpkgs.nixlore.dev>
References: <213222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213222#issuecomment-1409472178
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ofborg doesn't understands `sail-riscv-*:` prefix could you list them all ? and repush this commit ?
> 
> where do I check this?

My bad it seem to have found sail-riscv-rv32 and sail-riscv-rv64 by another means. It didn't find `riscv-gnu-toolchain-*`

You can check what is found here 
![image](https://user-images.githubusercontent.com/29592775/215612196-97f9fdc6-f5b3-455e-a7dd-ac354266ff2b.png)

The general rule of thumb is spell them all separated via comma no brace/abbreviations and it will be fine. So for the first commit `sail-riscv-rv32,sail-riscv-rv64: ...` or more if more attribute were added
