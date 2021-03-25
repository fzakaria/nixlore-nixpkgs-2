From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linbox: fatal error: CL/cl.h: No such file or directory
Date: Thu, 25 Mar 2021 05:33:32 +0000
Message-ID: <114471.c806376833@nixpkgs.nixlore.dev>
In-Reply-To: <114471@nixpkgs.nixlore.dev>
References: <114471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114471#issuecomment-806376833
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for explanation, @timokau! I guess there may be some mismatches between the system (CentOS 7)'s toolchain and/or ABIs and nixpkgs' one. As OpenCL related packages seems not in the inputs of `linbox` now, disabling it would be fine until someone really wants to use it.
