From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Theano: don't reference nvidia_x11
Date: Wed, 22 Sep 2021 12:07:11 +0000
Message-ID: <138875.c924867387@nixpkgs.nixlore.dev>
In-Reply-To: <138875@nixpkgs.nixlore.dev>
References: <138875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138875#issuecomment-924867387
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a follow up maybe we can also add nccl dependency to libgpuarray. (I have something WIP here https://github.com/knedlsepp/nixpkgs/commit/df0fb245a0710f65bd2246774de58ace4b68950b and it seems for libgpuarray to fully function we need more than just libcuda )
