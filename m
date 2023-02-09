From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: playwright
Date: Thu, 09 Feb 2023 10:02:31 +0000
Message-ID: <215450.c1423925334@nixpkgs.nixlore.dev>
In-Reply-To: <215450@nixpkgs.nixlore.dev>
References: <215450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215450#issuecomment-1423925334
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no, just tried to install dependencies with the CLI and no luck... It doesn't know how to install from Nix, it is looking for Ubuntu...
```
playwright install-deps chrome
BEWARE: your OS is not officially supported by Playwright; installing dependencies for Ubuntu as a fallback.
Installing dependencies...
Switching to root user to install dependencies...
sh: apt-get: not found
Failed to install browser dependencies
Error: Installation process exited with code: 127

```
