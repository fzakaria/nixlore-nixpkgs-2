From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssh*: 9.4p1 -> 9.5p1
Date: Mon, 09 Oct 2023 05:24:21 +0000
Message-ID: <259051.c1752363951@nixpkgs.nixlore.dev>
In-Reply-To: <259051@nixpkgs.nixlore.dev>
References: <259051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259051#issuecomment-1752363951
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test seems to be flaky on Hydra recently, maybe related?

```
server_localhost_only: output: 
Test "localhost-only" failed with error: "command `ss -nlt | grep '127.0.0.1:22'` failed (exit code 1)"
```
