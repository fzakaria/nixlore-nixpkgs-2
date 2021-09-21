From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glm: 0.9.8.5 -> 0.9.9.8
Date: Tue, 21 Sep 2021 17:00:32 +0000
Message-ID: <134913.c924178232@nixpkgs.nixlore.dev>
In-Reply-To: <134913@nixpkgs.nixlore.dev>
References: <134913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134913#issuecomment-924178232
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mmm, but there is no `libglm.so` to link with `-lglm`, it is a header only library.

There is no such library on the previous version neither:

```
$ tree /nix/store/l920xic0l8rs670ygc6bm6890gy9mwh7-glm-0.9.8.5/lib/
/nix/store/l920xic0l8rs670ygc6bm6890gy9mwh7-glm-0.9.8.5/lib/
├── cmake
│   └── glm
│       ├── glmConfig.cmake
│       ├── glmConfigVersion.cmake
│       └── glmTargets.cmake
└── pkgconfig
    └── glm.pc
```
