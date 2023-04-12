From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter: 3.3.8 -> 3.7.9
Date: Wed, 12 Apr 2023 12:11:52 +0000
Message-ID: <224090.c1505164697@nixpkgs.nixlore.dev>
In-Reply-To: <224090@nixpkgs.nixlore.dev>
References: <224090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224090#issuecomment-1505164697
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed once again due to hash mismatch
```
error: hash mismatch in fixed-output derivation '/nix/store/483xb8c5mx76r65rjr98nvi31f64zv14-yubioath-flutter-6.1.0-deps-flutter-v3.7.9-aarch64-linux.tar.gz.drv':
         specified: sha256-gReSoBt+mjtQHLEBdWwJuYClv1wG3NLRIpJZa3Mcixo=
            got:    sha256-5TuZn8GNVKIk5J5MHyuqMScHZ3WqEOVI52Zbfd/1EKk=
```

They might still be non reproducible.
