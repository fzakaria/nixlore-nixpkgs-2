From: "urlordjames" <urlordjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ethminer/amdgpu ring sdma0 timeout
Date: Sun, 03 Oct 2021 16:40:55 +0000
Message-ID: <111189.c932985131@nixpkgs.nixlore.dev>
In-Reply-To: <111189@nixpkgs.nixlore.dev>
References: <111189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111189#issuecomment-932985131
X-GitHub-Login: urlordjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DieracDelta here's what I've got that:
```
hardware.opengl.driSupport = true;

hardware.opengl.extraPackages = with pkgs; [
  amdvlk
  rocm-opencl-icd
  rocm-opencl-runtime
];
```

I'm also using `ethminer-free` from `nixpkgs-unstable`.  Not sure if this had any impact whatsoever but I also updated my BIOS at some point.
