From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TensorFlow ecosystem: `tensorflow` should never be in `propagatedBuildInputs`
Date: Tue, 01 Feb 2022 06:39:58 +0000
Message-ID: <157611.c1026521841@nixpkgs.nixlore.dev>
In-Reply-To: <157611@nixpkgs.nixlore.dev>
References: <157611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157611#issuecomment-1026521841
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well my thinking is that `tensorflowWithCuda` could be cached somewhere for multiple users to use. I've been uploading builds of `jaxlibWithCuda` and `tensorflowWithCuda` to my public cachix bucket [ploop](https://app.cachix.org/cache/ploop#pull).
