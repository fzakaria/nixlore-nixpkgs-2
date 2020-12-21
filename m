From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: 5.9.0 -> 5.10.0
Date: Mon, 21 Dec 2020 21:24:58 +0000
Message-ID: <107319.c749203257@nixpkgs.nixlore.dev>
In-Reply-To: <107319@nixpkgs.nixlore.dev>
References: <107319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107319#issuecomment-749203257
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TredwellGit thanks! :)
I've notified upstream about the outdated version string but forgot to consider that they might re-upload the tarball... I've updated the hash in b9ede6493f7871d0cd7df6a666fdaf37762ba0f3.

```console
$ diffoscope /nix/store/49v2zfa1cihv71wknz0lsyzr8yf8a7r4-iproute2-5.10.0.tar.xz /nix/store/hxdsz7k181miahdfyjfa1m72mc7d0ibb-iproute2-5.10.0.tar.xz
[...] // The dates of all files have changed
│ ├── iproute2-5.10.0/include/version.h
│ │ @@ -1 +1 @@
│ │ -static const char version[] = "5.9.0";
│ │ +static const char version[] = "5.10.0";
```
