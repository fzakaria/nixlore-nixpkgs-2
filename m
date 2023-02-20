From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffe: use pre-CUDNN 8.x
Date: Mon, 20 Feb 2023 17:43:08 +0000
Message-ID: <217330.c1437363585@nixpkgs.nixlore.dev>
In-Reply-To: <217330@nixpkgs.nixlore.dev>
References: <217330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217330#issuecomment-1437363585
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar @avitex would you mind giving this a quick once-over? The change is the addition of a conditional to ensure `caffe` isn't built with a version of CUDNN which is too new.
