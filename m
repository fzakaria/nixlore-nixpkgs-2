From: "alcarithemad" <alcarithemad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mono fails to build on aarch64-darwin
Date: Thu, 27 Jan 2022 19:09:06 +0000
Message-ID: <151720.c1023552187@nixpkgs.nixlore.dev>
In-Reply-To: <151720@nixpkgs.nixlore.dev>
References: <151720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151720#issuecomment-1023552187
X-GitHub-Login: alcarithemad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An ex-Xamarin friend suggested adding `MONO_LOG_LEVEL=debug`, and with that `build-macos_aot.log` stops being an empty file and instead contains:

```
Mono: Config attempting to parse: '/Users/csv/scratch/2022-01-26-monobuild-KLaIPv/mono-6.12.0.122/mono-6.12.0.122/runtime/etc/mono/config'.
```
