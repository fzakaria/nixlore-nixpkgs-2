From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: reintroduce limiting by system load
Date: Tue, 27 Sep 2022 06:07:53 +0000
Message-ID: <192799.c1259022583@nixpkgs.nixlore.dev>
In-Reply-To: <192799@nixpkgs.nixlore.dev>
References: <192799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192799#issuecomment-1259022583
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But by reducing `--cores` you slow down big builds, and many other builds are single-core.  It's hard to find a good fixed split, unless you can be patient like Hydra (`--cores 2` for almost all jobs).
