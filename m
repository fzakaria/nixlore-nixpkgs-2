From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudnn: init cudnn_8_3 at 8.3.0
Date: Mon, 14 Feb 2022 23:15:25 +0000
Message-ID: <158218.c1039669829@nixpkgs.nixlore.dev>
In-Reply-To: <158218@nixpkgs.nixlore.dev>
References: <158218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158218#issuecomment-1039669829
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah https://www.tensorflow.org/install/source#gpu indicates that tensorflow 2.7 is tested against cuDNN 8.1 so maybe that's why 8.3 is a problem. But OTOH JAX doesn't work with 8.1... Maybe we'll need two versions?
