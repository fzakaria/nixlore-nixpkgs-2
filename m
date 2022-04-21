From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] colmap: fix for cuda11.6/gcc11
Date: Thu, 21 Apr 2022 21:33:47 +0000
Message-ID: <169623.c1105782838@nixpkgs.nixlore.dev>
In-Reply-To: <169623@nixpkgs.nixlore.dev>
References: <169623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169623#issuecomment-1105782838
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, these are the same errors I was trying to fix. I'm now retrying with:

```
"-DCMAKE_CUDA_STANDARD=14"
```
