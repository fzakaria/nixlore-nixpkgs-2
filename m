From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: restore OpenCL support.
Date: Thu, 02 Sep 2021 17:01:24 +0000
Message-ID: <136402.c911884318@nixpkgs.nixlore.dev>
In-Reply-To: <136402@nixpkgs.nixlore.dev>
References: <136402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136402#issuecomment-911884318
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I suggested that the additional output of `mesa.opencl-driver` could contain files which are present in `mesa_opencl` and are not present in `mesa` (because `mesa_opencl` is supposed to be used where `mesa` is already present).
Never mind, this is just a small optimization that can be done later.
It's more important to somehow repair OpenCL, which has been broken for months.
