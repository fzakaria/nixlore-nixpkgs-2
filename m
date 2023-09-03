From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.perlnavigator: init at 0.6.0
Date: Sun, 03 Sep 2023 17:07:56 +0000
Message-ID: <252821.c1704354884@nixpkgs.nixlore.dev>
In-Reply-To: <252821@nixpkgs.nixlore.dev>
References: <252821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252821#issuecomment-1704354884
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You have to use `buildNpmPackage` four times. And then you probably have to remove the postinstall script from package.json.

I know this, and I'm only interested on the server part. What I'm on doubt is how to install something that is not listed on the `package.json`, which is the point where I was stuck in the beginning.

For example, I can ignore the scripts with `npmFlags = "--ignore-scripts"` and from there I don't have to consider the `postinstall` part, but now I get another package that is not listed on the `package.json` (`vscode-uri`). Should I patch the `package.json`?
