From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gjs: 1.64.2 -> 1.64.3
Date: Wed, 10 Jun 2020 20:56:27 +0000
Message-ID: <89955.c642253725@nixpkgs.nixlore.dev>
In-Reply-To: <89955@nixpkgs.nixlore.dev>
References: <89955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89955#issuecomment-642253725
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like meson tests now succeed.

I also see the following warning, which warrant investigation since we have `C.UTF-8`:

```
meson.build:660: WARNING: Your libc does not have the C.UTF-8 locale and no other
suitable UTF-8 fallback locale could be found. You can still build GJS, but
some tests will fail.
```

The patch fixes installed tests too.
