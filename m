From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcloud: 1.29.0 -> 1.29.5
Date: Tue, 26 Apr 2022 02:07:28 +0000
Message-ID: <170335.c1109222037@nixpkgs.nixlore.dev>
In-Reply-To: <170335@nixpkgs.nixlore.dev>
References: <170335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170335#issuecomment-1109222037
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works on darwin-aarch, but could you add in version information via ldflags, as otherwise I get:
```
[nix-shell:~/.cache/nixpkgs-review/pr-170335]$ hcloud version
hcloud was not built properly
```

PS, thanks for enabling tests
