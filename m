From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire: No sound after connecting to Bluetooth device
Date: Sat, 15 Jul 2023 17:19:53 +0000
Message-ID: <239890.c1636831245@nixpkgs.nixlore.dev>
In-Reply-To: <239890@nixpkgs.nixlore.dev>
References: <239890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239890#issuecomment-1636831245
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the problematic commit with `git bisect`:

```log
b58599373e67c8b09c16384450f28de965d7afa8 is the first bad commit
```

The commit updates `pipewire` from `0.3.67` to `0.3.68`.
