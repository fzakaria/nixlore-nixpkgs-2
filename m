From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/postgresql: correct manual
Date: Fri, 18 Feb 2022 13:24:41 +0000
Message-ID: <160380.c1044524012@nixpkgs.nixlore.dev>
In-Reply-To: <160380@nixpkgs.nixlore.dev>
References: <160380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160380#issuecomment-1044524012
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand. Do people generally update `stateVersion`? I have it pinned from when I first installed nixos. The comment above says
```
  # This value determines the NixOS release with which your system is to be
  # compatible, in order to avoid breaking some software such as database
  # servers. You should change this only after NixOS release notes say you
  # should.
```

it specifically mentions database servers
