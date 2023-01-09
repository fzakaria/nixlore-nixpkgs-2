From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/mate: init
Date: Mon, 09 Jan 2023 00:47:36 +0000
Message-ID: <209709.c1374981741@nixpkgs.nixlore.dev>
In-Reply-To: <209709@nixpkgs.nixlore.dev>
References: <209709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209709#issuecomment-1374981741
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have run the test locally with the command:

```console
$ nix-build --option sandbox true -K nixos/tests/mate.nix
```

And I have got the resulting image:

![screen](https://user-images.githubusercontent.com/1217934/211227107-8c7efab5-aed7-4eac-8783-a371a28e4fd7.png)
