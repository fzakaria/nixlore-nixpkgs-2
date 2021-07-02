From: "walkermalling" <walkermalling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu-pro fails to evaluate
Date: Fri, 02 Jul 2021 00:10:35 +0000
Message-ID: <127275.c872623885@nixpkgs.nixlore.dev>
In-Reply-To: <127275@nixpkgs.nixlore.dev>
References: <127275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127275#issuecomment-872623885
X-GitHub-Login: walkermalling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also breaks with `amdgpu` not just `amdgpu-pro`, e.g.: `services.xserver.videoDrivers = [ "amdgpu" ];`
