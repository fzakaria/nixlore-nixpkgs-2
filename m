From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: replace Net::DBus with busctl
Date: Thu, 04 Aug 2022 08:49:46 +0000
Message-ID: <185067.c1204958226@nixpkgs.nixlore.dev>
In-Reply-To: <185067@nixpkgs.nixlore.dev>
References: <185067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185067#issuecomment-1204958226
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test:
- [X] nixos.switchTest
- [X] cross build of sd-image-aarch64
  - [X] does not contain perlPackages.LWP and its deps  
- [ ] dogfood on local installs
- [ ] check that error behavior is equivalent to the Net::DBus implementation
- [ ] check if unicode handling is an issue
