From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender segfaults on OpenCL render
Date: Thu, 17 Sep 2020 23:16:41 +0000
Message-ID: <97401.c694549483@nixpkgs.nixlore.dev>
In-Reply-To: <97401@nixpkgs.nixlore.dev>
References: <97401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97401#issuecomment-694549483
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danieldk i tried your amdgpu-rocm thing but now blender crashes with this error when opening user preferences:
```
Read prefs: /home/ash/.config/blender/2.83/config/userpref.blend
mesa: CommandLine Error: Option 'h' registered more than once!
LLVM ERROR: inconsistency in registered CommandLine options
zsh: abort (core dumped)  blender
```
is this the error you mentioned you didn't have time to debug?
