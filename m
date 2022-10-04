From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: drop warnings to improve evaluation time
Date: Tue, 04 Oct 2022 19:43:01 +0000
Message-ID: <193706.c1267496374@nixpkgs.nixlore.dev>
In-Reply-To: <193706@nixpkgs.nixlore.dev>
References: <193706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193706#issuecomment-1267496374
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What happens if you move it into a `let`-block at the beginning of the file?

I just tried doing that but it references local variables so that does not work.

---

Thats the old flamegraph if you want to explore it 
[nix-function-calls.zip](https://github.com/NixOS/nixpkgs/files/9710088/nix-function-calls.zip)
