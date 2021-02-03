From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Wed, 03 Feb 2021 22:30:30 +0000
Message-ID: <100655.c772871177@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-772871177
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw, i'm currently trying to figure out if it's possible to get it to run without adding `mesa.drivers` or `nvidia_x11` to `environment.systemPackages` but it seems like it's finding vulkan icd files in `/run/current-system/sw/share/vulkan/icd.d` and not otherwise...

edit: that path also exists in `/run/opengl-driver`, but it's apparently not being searched.
