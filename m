From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starship prompt failing to build on MacOs
Date: Mon, 21 Mar 2022 08:09:42 +0000
Message-ID: <160876.c1073578640@nixpkgs.nixlore.dev>
In-Reply-To: <160876@nixpkgs.nixlore.dev>
References: <160876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160876#issuecomment-1073578640
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyball, the difference is probably the stdenv. x86_64-darwin's stdenv is composed of the open source releases for version 10.12. Aarch64-darwin's stdenv uses SDK 10.14 built by Apple.
