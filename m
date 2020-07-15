From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rocm-opencl-icd: init at 3.5.0
Date: Wed, 15 Jul 2020 16:55:04 +0000
Message-ID: <92914.c658880380@nixpkgs.nixlore.dev>
In-Reply-To: <92914@nixpkgs.nixlore.dev>
References: <92914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92914#issuecomment-658880380
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Flakebi You should be able to forego that environment variable if you [install the package](https://github.com/acowley/nixos-rocm#installation), specifically the `hardware.opengl.extraPackages = [ pkgs.rocm-opencl-icd ];` part.
