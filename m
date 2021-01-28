From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Thu, 28 Jan 2021 14:21:54 +0000
Message-ID: <100655.c769086927@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-769086927
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer doing this in runScript gives permission denied errors since steam is not usually run as root:

```
mkdir: cannot create directory ‘/var/cache/ldconfig/’: Permission denied
ldconfig: Can't link /run/opengl-driver/lib/libXvMCgallium.so.1 to libXvMCr600.so.1.0.0
ldconfig: Can't create temporary cache file /var/cache/ldconfig/ld.so.cache~: No such file or directory
```
