From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maturinBuildHook assumes target path
Date: Thu, 07 Dec 2023 15:18:14 +0000
Message-ID: <246882.c1845535207@nixpkgs.nixlore.dev>
In-Reply-To: <246882@nixpkgs.nixlore.dev>
References: <246882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246882#issuecomment-1845535207
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #272661 the `cargoRoot` will be taken into account, when moving the wheel into the dist directory.
