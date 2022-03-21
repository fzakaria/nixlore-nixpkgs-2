From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make cudatoolkit 11.x and cudnn 8.x the default major versions [WIP]
Date: Mon, 21 Mar 2022 21:08:16 +0000
Message-ID: <164820.c1074419735@nixpkgs.nixlore.dev>
In-Reply-To: <164820@nixpkgs.nixlore.dev>
References: <164820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164820#issuecomment-1074419735
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the current pytorch version. According to my testing cudnn 7.6 with CUDA 10.2 is the latest version combo that I could get to work. But it sounds like upgrading to cudnn 8.3 is useful for the building latest pytorch? @rehno-lindeque Is there any documentation on the pytorch side of things about what versions of cuDNN/CUDA they support?
