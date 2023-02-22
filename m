From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffe: use pre-CUDNN 8.x
Date: Wed, 22 Feb 2023 01:35:26 +0000
Message-ID: <217330.c1439313962@nixpkgs.nixlore.dev>
In-Reply-To: <217330@nixpkgs.nixlore.dev>
References: <217330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217330#issuecomment-1439313962
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the useless check in assert that CUDNN was of the correct version given that the `let` statement handles that.

Also removed the PR stack info in the header because it can be merged independently of the others.
