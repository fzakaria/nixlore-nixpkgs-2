From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flatbuffers: init at 1.12.0
Date: Thu, 12 Nov 2020 14:49:29 +0000
Message-ID: <103554.c726124477@nixpkgs.nixlore.dev>
In-Reply-To: <103554@nixpkgs.nixlore.dev>
References: <103554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103554#issuecomment-726124477
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@djanatyn The only thing I can think of that might be cleaner is a 
```
let 
  fltbuf = pkgs.flatbuffers;
in
...
```
but that doesn't change that `pkgs` has to be passed rather than `flatbuffers`.
