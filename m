From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUDA in 22.05
Date: Tue, 31 May 2022 13:09:43 +0000
Message-ID: <167068.c1142115973@nixpkgs.nixlore.dev>
In-Reply-To: <167068@nixpkgs.nixlore.dev>
References: <167068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167068#issuecomment-1142115973
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The state of things at the time of the release landing:
![image](https://user-images.githubusercontent.com/9720532/171177214-28c4591b-d584-40e5-b9b3-6d3718b12d9d.png)

I believe it would be still justifiable to backport some incremental improvements, fixes, and extensions as we make them. In particular, in the release we still
- [ ] haven't finished migrating downstream expressions to the redistributable `cudaPackages`, even the fundamental packages like 
  - [ ] `pytorch`,
  - [ ]  `jax`,
  - [ ]  or `tensorflow`;
- [ ] don't have a good control of the closure size, e.g. when building docker images with deep learning packages: https://github.com/NixOS/nixpkgs/issues/173462
- ..?
