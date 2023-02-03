From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule, buildGoPackage: default to 1.20
Date: Fri, 03 Feb 2023 02:49:08 +0000
Message-ID: <208706.c1414731723@nixpkgs.nixlore.dev>
In-Reply-To: <208706@nixpkgs.nixlore.dev>
References: <208706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208706#issuecomment-1414731723
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about my recent changes to add more pre and post phases?

Here's what I found that has a broken vendor hash after that change.

```
cue
docker-compose
gocryptfs
goofys
ijq
pistol
shfmt
```
