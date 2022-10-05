From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudatoolkit: reintroduce version 11.7.0 to master
Date: Wed, 05 Oct 2022 05:55:38 +0000
Message-ID: <185557.c1267976077@nixpkgs.nixlore.dev>
In-Reply-To: <185557@nixpkgs.nixlore.dev>
References: <185557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185557#issuecomment-1267976077
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TensorRT and mathematica require special downloads. 

`ethminer`, `numbaWithCuda`, and `pyrealsense2WithCuda ` are all failing on master. We should mark them as broken.

So this change LGTM modulo the formatting changes mentioned above.
