From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit: added 11.6.0
Date: Fri, 25 Feb 2022 08:53:52 +0000
Message-ID: <158114.c1050657877@nixpkgs.nixlore.dev>
In-Reply-To: <158114@nixpkgs.nixlore.dev>
References: <158114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158114#issuecomment-1050657877
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that we may want to add another edition of `cudnn_8_3` with this new `cudatoolkit` version, but technically speaking I don't see CUDA 11.6 listed in the support matrix for cuDNN 8.3.0 (which is what `cudnn_8_3` is atm): https://docs.nvidia.com/deeplearning/cudnn/archives/cudnn-830/support-matrix/index.html
