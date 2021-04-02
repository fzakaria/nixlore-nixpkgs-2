From: "heijligen" <heijligen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: add possibility to add command Line arguments
Date: Fri, 02 Apr 2021 21:00:51 +0000
Message-ID: <118360.c812713859@nixpkgs.nixlore.dev>
In-Reply-To: <118360@nixpkgs.nixlore.dev>
References: <118360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118360#issuecomment-812713859
X-GitHub-Login: heijligen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently no released vscode / vscodium features wayland support. It will need electron 12. I've my own vscode (code-oss) build with electron 12 patches and wayland support. https://github.com/microsoft/vscode/pull/120034
The option is for passing any command line argument to vscode -> electron -> chromium. Wayland support is only my usecase for this.
