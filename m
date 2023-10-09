From: "nephalemsec" <nephalemsec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: 0.3.0 -> 0.4.1
Date: Mon, 09 Oct 2023 05:31:55 +0000
Message-ID: <257430.c1752369458@nixpkgs.nixlore.dev>
In-Reply-To: <257430@nixpkgs.nixlore.dev>
References: <257430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257430#issuecomment-1752369458
X-GitHub-Login: nephalemsec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the hash values for anyone who doesn't want to wait for me:

```Nix
  filename =
    if stdenv.isDarwin then
      "${appname}-${version}-mac-x64.zip"
    else
      "${appname}-${version}-linux-x64.tar.xz";
  src = fetchurl {
    url =
      "https://github.com/jeffvli/feishin/releases/download/v${version}/${filename}";
    sha256 =
      if stdenv.isDarwin then
        "sha256-6GYp9uzlR1eVRYhNU3kOmcUOPFY3J9eJPqN+TucNavA="
      else
        "sha256-Y8r329rO7z8V2xP/uRsjTFJfvTn+zyeAYzq6fKDxXs4=";
  };
  ```
