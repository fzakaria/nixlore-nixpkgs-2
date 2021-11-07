From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 21.11
Date: Sun, 07 Nov 2021 19:55:54 +0000
Message-ID: <144627.c962670816@nixpkgs.nixlore.dev>
In-Reply-To: <144627@nixpkgs.nixlore.dev>
References: <144627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144627#issuecomment-962670816
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's take a look at the newly failing jobs:
- https://hydra.nixos.org/eval/1719835?filter=x86_64-linux&compare=1718890&full=#tabs-now-fail  
- https://hydra.nixos.org/eval/1719835?filter=x86_64-darwin&compare=1718890&full=#tabs-now-fail  
- https://hydra.nixos.org/eval/1719835?filter=aarch64-linux&compare=1718890&full=#tabs-now-fail

x86_64-linux seems to need ceph work
x86_64-darwin needs arrow-cpp
aarch64-linux  needs .... perhaps a restart on the jobs

https://tomberek.info/eval_reports/1719835.html
