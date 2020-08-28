From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-fresh: 6.4.3.2 -> 7.0.0.3
Date: Fri, 28 Aug 2020 06:09:42 +0000
Message-ID: <96474.c682345344@nixpkgs.nixlore.dev>
In-Reply-To: <96474@nixpkgs.nixlore.dev>
References: <96474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96474#issuecomment-682345344
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I didn't know it was generated. Then of course it doesn't really matter. Just keep it as-is.

Everything built and seems to work fine. I see some warnings (during saving in writer) but they're probably not nix-specific, so I think it's all good. I've tried to run all binaries and they all seem to work as expected.

```
(soffice:6196): dconf-WARNING **: 07:59:06.668: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
```
