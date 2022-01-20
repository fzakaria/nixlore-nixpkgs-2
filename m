From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] live555: 2019.11.22 -> 2022.01.21
Date: Thu, 20 Jan 2022 22:42:19 +0000
Message-ID: <155725.c1017991142@nixpkgs.nixlore.dev>
In-Reply-To: <155725@nixpkgs.nixlore.dev>
References: <155725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155725#issuecomment-1017991142
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This just needs

```
x86_64-darwin = "macosx";
```

replaced with

```
x86_64-darwin = "macosx-catalina";
```

to fix. This is the earliest release the source has a config for, and probably has the best hope of working back to 10.12.

p.s. try reading http://www.live555.com/liveMedia/faq.html and see how far you get before your head explodes - particularly the section "Questions about the libraries' source code"
