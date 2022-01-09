From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commit-formatter: init at 0.2.1
Date: Sun, 09 Jan 2022 15:22:26 +0000
Message-ID: <154110.c1008317658@nixpkgs.nixlore.dev>
In-Reply-To: <154110@nixpkgs.nixlore.dev>
References: <154110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154110#issuecomment-1008317658
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Eliot00/commit-formatter/blob/2752a3b845b3d43a4442f6fe64b619af3f46eafd/src/main.rs#L42
Maybe we need to wrap the program to make sure we have git in PATH?

```nix
wrapProgram $out/bin/git-cf --prefix PATH : "${lib.makeBinPath [ git ]}"
```
