From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vsftpd: enable seccomp
Date: Mon, 28 Feb 2022 02:24:28 +0000
Message-ID: <158974.c1053807930@nixpkgs.nixlore.dev>
In-Reply-To: <158974@nixpkgs.nixlore.dev>
References: <158974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158974#issuecomment-1053807930
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This isn't my first nixos test

I'm sorry man. I need more sleep.

One last thing - with `nixosTests` we can run the nixos tests when the package changes:     
```
passthru = {
  tests = { inherit (nixosTests) vsftpd; };
};
```

We probably want this.

Thank you for your patience!
