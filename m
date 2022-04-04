From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raiden: v3.0.1
Date: Mon, 04 Apr 2022 09:15:57 +0000
Message-ID: <166987.c1087312367@nixpkgs.nixlore.dev>
In-Reply-To: <166987@nixpkgs.nixlore.dev>
References: <166987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166987#issuecomment-1087312367
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I don't have a Mac so I don't think I'll be able to help. Can you check if the symbol exists in the darwin variant of boost shared library?

```
$ nm -C /nix/store/ciivxv395fwp837rf9zkvb7x7d485n04-boost-1.72.0/lib/libboost_program_options.so | grep "boost::program_options::to_internal"
```

replace the path of boost with the path you are using in your build (you can find it in build log)
