From: "ankit-pn" <ankit-pn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker image scanning issue
Date: Tue, 04 Jul 2023 13:24:01 +0000
Message-ID: <240509.c1620247960@nixpkgs.nixlore.dev>
In-Reply-To: <240509@nixpkgs.nixlore.dev>
References: <240509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240509#issuecomment-1620247960
X-GitHub-Login: ankit-pn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a temporary solution for those who are using it for fluidattacks thing

In Dockerfile of casascan change 

```yaml
RUN nix-env -if https://github.com/fluidattacks/makes/archive/22.09.tar.gz
```

to 

```yaml
RUN nix-env -if https://github.com/fluidattacks/makes/archive/23.04.tar.gz
```

And everything will work fine.
