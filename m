From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] func: init at 1.7.0
Date: Wed, 02 Nov 2022 10:10:46 +0000
Message-ID: <197996.r1164891260@nixpkgs.nixlore.dev>
In-Reply-To: <197996@nixpkgs.nixlore.dev>
References: <197996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197996#pullrequestreview-1164891260
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Did a quick test with Docker on NixOS and worked like a charm.

```
cd /tmp
func create -l go hello
cd hello
func run -r local # takes a while
docker ps # in other terminal
func invoke # in other terminal
```

Reviewed-by: bryanasdev000 <bryanasdev000@users.noreply.github.com>
