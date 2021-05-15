From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovide: init at ba42855
Date: Sat, 15 May 2021 06:58:26 +0000
Message-ID: <122998.c841612006@nixpkgs.nixlore.dev>
In-Reply-To: <122998@nixpkgs.nixlore.dev>
References: <122998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122998#issuecomment-841612006
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could run this neovide successfully on following three NixOS 20.09 machines:
```
amdgpu1$ vulkaninfo | grep GPU
                GPU id  : 0 (AMD RADV POLARIS10 (LLVM 9.0.1))
```
```
amdgpu2$ vulkaninfo | grep GPU
                GPU id  : 0 (AMD RADV PITCAIRN (LLVM 9.0.1))
```
```
nvidia$ vulkaninfo | grep GPU
                GPU id  : 0 (Quadro M12000)
```
