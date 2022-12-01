From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solfege: add gdk-pixbuf to nativeBuildInputs
Date: Thu, 01 Dec 2022 11:19:27 +0000
Message-ID: <203892.c1333610481@nixpkgs.nixlore.dev>
In-Reply-To: <203892@nixpkgs.nixlore.dev>
References: <203892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203892#issuecomment-1333610481
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, you also need to add it into args (i.e. somewhere in line 1-6) to make CI happy. But since this [builds fine on hydra](https://hydra.nixos.org/job/nixpkgs/trunk/solfege.x86_64-linux), it will be nice to provide more information for us, e.g.:

- What problem you are experiencing / why this is needed
- Why `nativeBuildInputs` and not `buildInputs`

in the "Description of changes" of your PR template and your commit message
