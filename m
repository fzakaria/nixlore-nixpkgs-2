From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Tue, 07 Sep 2021 11:41:37 +0000
Message-ID: <128749.c914231825@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-914231825
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, the output hash differs on aarch64-darwin and x86_64-linux. When `createTarball` is set to `false`, it produces the same hash on both systems. 

![screenshot1](https://user-images.githubusercontent.com/86169957/132342622-994d3b2e-e076-4345-877f-cb8257a4b927.png)
