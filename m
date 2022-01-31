From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toml2json: init at 1.3.0
Date: Mon, 31 Jan 2022 17:52:41 +0000
Message-ID: <157426.c1026048022@nixpkgs.nixlore.dev>
In-Reply-To: <157426@nixpkgs.nixlore.dev>
References: <157426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157426#issuecomment-1026048022
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 157426` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- toml2json

<hr>
```
[nix-shell:~/.cache/nixpkgs-review/pr-157426]$ toml2json ~/git/rust-openvr/Cargo.toml
{"badges":{"maintenance":{"status":"passively-maintained"},"travis-ci":{"repository":"rust-openvr/rust-openvr"}},"dependencies":{"lazy_static":"1.3.0","openvr_sys":"2.0.3"},"package":{"authors":["Colin Sherratt","Erick Tryzelaar","Rene Eichhorn","Benjamin Saunders"],"categories":["hardware-support","api-bindings"],"description":"A high-level binding for OpenVR.","homepage":"https://github.com/rust-openvr/rust-openvr","keywords":["vr","vive","steamvr"],"license":"MIT","name":"openvr","repository":"https://github.com/rust-openvr/rust-openvr","version":"0.6.0"}}
```
