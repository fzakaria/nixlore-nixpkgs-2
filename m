From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpufetch: init at 0.94
Date: Wed, 07 Apr 2021 22:42:00 +0000
Message-ID: <118411.c815308270@nixpkgs.nixlore.dev>
In-Reply-To: <118411@nixpkgs.nixlore.dev>
References: <118411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118411#issuecomment-815308270
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now the files are installed:

```
[nix-shell:~/.cache/nixpkgs-review/pr-118411]$ cpufetch
cpufetch: command not found

[nix-shell:~/.cache/nixpkgs-review/pr-118411]$ tree results/
results/
└── cpufetch -> /nix/store/xi0vdzx4pchrwg8y6i24iyw8fhh0camh-cpufetch-0.94

1 directory, 0 files

[nix-shell:~/.cache/nixpkgs-review/pr-118411]$ tree /nix/store/xi0vdzx4pchrwg8y6i24iyw8fhh0camh-cpufetch-0.94
/nix/store/xi0vdzx4pchrwg8y6i24iyw8fhh0camh-cpufetch-0.94
├── share
│   ├── licenses
│   │   └── cpufetch
│   │       └── LICENSE
│   └── man
│       └── man8
│           └── cpufetch.8.gz
└── usr
    └── bin
        └── cpufetch

7 directories, 3 files
```

Not sure why i can't run it in the shell. Maybe because it's in usr/bin?

It works when i run the full path.
