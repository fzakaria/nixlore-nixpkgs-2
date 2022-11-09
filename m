From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File-roller extracts an empty file from apk
Date: Wed, 09 Nov 2022 12:52:01 +0000
Message-ID: <199992.c1308704971@nixpkgs.nixlore.dev>
In-Reply-To: <199992@nixpkgs.nixlore.dev>
References: <199992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199992#issuecomment-1308704971
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce with `7zz` on `PATH` either. Are you sure it works if you uninstall 7zz, or mask the path?

```
env PATH= "$(type -p file-roller)"
```
