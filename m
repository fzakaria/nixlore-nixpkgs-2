From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon with amdgpu-pro driver: xorg fails to start
Date: Fri, 08 Apr 2022 18:49:07 +0000
Message-ID: <167909.c1093225518@nixpkgs.nixlore.dev>
In-Reply-To: <167909@nixpkgs.nixlore.dev>
References: <167909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167909#issuecomment-1093225518
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you share `modinfo amdgpu`, `uname -a`, and `dmesg` here for reference?  I'd like to make sure it's actually loading the dkms amdgpu module, but I'm not 100% sure how to verify that.  It'll be a few days before I can test it myself to compare.
