From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Desktop files created by Chromium should point to wrapper
Date: Sat, 25 Sep 2021 15:35:52 +0000
Message-ID: <138572.c927137978@nixpkgs.nixlore.dev>
In-Reply-To: <138572@nixpkgs.nixlore.dev>
References: <138572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138572#issuecomment-927137978
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setting the `CHROME_WRAPPER` env var in the wrapper script may help 
https://source.chromium.org/chromium/chromium/src/+/main:chrome/browser/shell_integration_linux.cc;drc=b8f43a4e55639b03f76eccc6f6b951f2d06b8833;l=405
