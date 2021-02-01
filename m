From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: haskellPackages.tensorflow: 2020-05-22 -> 2020-11-14
Date: Mon, 01 Feb 2021 05:15:18 +0000
Message-ID: <111399.c770570911@nixpkgs.nixlore.dev>
In-Reply-To: <111399@nixpkgs.nixlore.dev>
References: <111399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111399#issuecomment-770570911
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yeah.

Also although `tensorflow` works now some other necessary packages such as `tensorflow-core-ops` are broken pending the haskell package being made compatible with tf 2.4: https://github.com/tensorflow/haskell/pull/271

I'll mark this as WIP until that's resolved.
