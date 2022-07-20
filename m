From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visidata: add runtime dependency of clipboard commands
Date: Wed, 20 Jul 2022 06:04:25 +0000
Message-ID: <182011.c1189864859@nixpkgs.nixlore.dev>
In-Reply-To: <182011@nixpkgs.nixlore.dev>
References: <182011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182011#issuecomment-1189864859
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think about having something like:

```
lib.optionals withXclip [ xclip ];
```

instead?  And then we could default `withXclip` to `stdenv.isLinux`
