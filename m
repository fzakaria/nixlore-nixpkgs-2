From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muzika: unstable-2023-06-07 -> unstable-2023-11-07
Date: Fri, 28 Jul 2023 12:12:11 +0000
Message-ID: <237537.c1655577929@nixpkgs.nixlore.dev>
In-Reply-To: <237537@nixpkgs.nixlore.dev>
References: <237537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237537#issuecomment-1655577929
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I updated the app and added a now required `libsecret` dependency. Unfortunately the app only starts after executing the Gnome Keyring:

```
gnome-keyring-daemon --start -d --components=pkcs11,secrets,ssh
```

Is this something I could avoid or workaround?
