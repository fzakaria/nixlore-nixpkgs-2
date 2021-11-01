From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: pin aiounifi to v28
Date: Mon, 01 Nov 2021 16:02:03 +0000
Message-ID: <144119.c956360348@nixpkgs.nixlore.dev>
In-Reply-To: <144119@nixpkgs.nixlore.dev>
References: <144119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144119#issuecomment-956360348
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought it wouldn't run these tests since I don't use unifi in my own configuration.

If you build the package (`nix-build -A home-assistant`) all tests are run. If you use the module no tests (`doInstallCheck = false;`) will be run. Only the module knows about your configuration.
