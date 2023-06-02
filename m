From: "StefanSchroeder" <StefanSchroeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcloud crashes with SIGSEGV on recent nixpkgs unstable
Date: Fri, 02 Jun 2023 20:18:43 +0000
Message-ID: <226339.c1574269238@nixpkgs.nixlore.dev>
In-Reply-To: <226339@nixpkgs.nixlore.dev>
References: <226339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226339#issuecomment-1574269238
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could you offer a workaround while this patchelf-error is not fixed? For non-flake users?
> 
> @StefanSchroeder you can do essentially the same as I did, but instead of getting the 22.11 nixpkgs through a flake input, you get it with `fetchTarball`.

Ummmh, my Nix-foo is not that well developed. Would you guide me through it? I installed 23.05 yesterday. I can examine and patch pcloud/default.nix. But as far as I understand, the error is outside of pcloud. So, where exactly would I put the `fetchTarball`?
