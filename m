From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ferdi silently fails to connect to internal server
Date: Fri, 06 Aug 2021 10:15:22 +0000
Message-ID: <130509.c894159318@nixpkgs.nixlore.dev>
In-Reply-To: <130509@nixpkgs.nixlore.dev>
References: <130509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130509#issuecomment-894159318
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nightly above was built with these changes:
```
  # version = "5.6.0-beta.6";
  version = "5.6.1-nightly.16";
  src = fetchurl {
    # url = "https://github.com/getferdi/ferdi/releases/download/v${version}/ferdi_${version}_amd64.deb";
    url = "https://github.com/getferdi/nightlies/releases/download/v${version}/ferdi_${version}_amd64.deb";
    # sha256 = "sha256-Q1HSAEVcaxFyOq7oWqa6AJJpsBKRxbsKb9ydyK/gH/A=";
    sha256 = "1sm4pal7yimgw37ycv33z6gyx8yrxj2fbgnx6vvwwpgig09rj7vp";
  }
```
