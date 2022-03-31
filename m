From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man: prevent duplication of options
Date: Thu, 31 Mar 2022 22:27:40 +0000
Message-ID: <166509.c1085190212@nixpkgs.nixlore.dev>
In-Reply-To: <166509@nixpkgs.nixlore.dev>
References: <166509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166509#issuecomment-1085190212
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, building the manual with `nix-build nixos/release.nix -A manualHTML.x86_64-linux` and looking at `result/share/doc/nixos/options.html`, I see only single link:

![image](https://user-images.githubusercontent.com/705123/161159851-b5196acd-b481-4bae-9599-cee453b1c3a4.png)
