From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groonga: 12.0.7 -> 12.1.0
Date: Wed, 04 Jan 2023 14:27:15 +0000
Message-ID: <206713.c1370997415@nixpkgs.nixlore.dev>
In-Reply-To: <206713@nixpkgs.nixlore.dev>
References: <206713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206713#issuecomment-1370997415
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin build is a [regression](https://hydra.nixos.org/job/nixpkgs/trunk/groonga.x86_64-darwin):

```
../../version:1:1: error: expected unqualified-id
12.1.0
^
```

https://logs.nix.ci/?key=nixos/nixpkgs.206713&attempt_id=a5d4ae54-59ce-47e2-a6fa-f6718eee7ba3
