From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch on unstable/master. CA cert error
Date: Thu, 08 Jun 2023 07:18:28 +0000
Message-ID: <236561.c1582023269@nixpkgs.nixlore.dev>
In-Reply-To: <236561@nixpkgs.nixlore.dev>
References: <236561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236561#issuecomment-1582023269
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure the real issue is earlier:

```
dirname: /home/k900/.local/share/Steam/ubuntu12_32/steam-runtime/lib/x86_64-linux-gnu/libattr.so.1: version `ATTR_1.3' not found (required by dirname)
```
