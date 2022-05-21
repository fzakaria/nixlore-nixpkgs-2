From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hammer: bump revision and fix build
Date: Sat, 21 May 2022 17:51:32 +0000
Message-ID: <173880.c1133730449@nixpkgs.nixlore.dev>
In-Reply-To: <173880@nixpkgs.nixlore.dev>
References: <173880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173880#issuecomment-1133730449
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using

```
  src = fetchzip {
    url = "https://gitlab.special-circumstanc.es/hammer/hammer/-/archive/nightly_20220505/hammer-nightly_20220505.zip";
    sha256 = "0pgkykbqfsj1n96pc67hq65ysi4qgmkl7iwp6pjf26cwgi963in4";
  };
```

it also builds happily for me on macos 10.15.
