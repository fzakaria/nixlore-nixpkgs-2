From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage: tries to install axios but it's not in the npmDeps causing `ENOTCACHED`
Date: Mon, 18 Sep 2023 15:08:08 +0000
Message-ID: <253879.c1723648796@nixpkgs.nixlore.dev>
In-Reply-To: <253879@nixpkgs.nixlore.dev>
References: <253879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253879#issuecomment-1723648796
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I lost motivation in packaging appium as node isn't my forte and it would have been more of a drive-by contribution anyways and that's probably not good enough for such a project.

I just wanted to report that buildNpmPackage failed me here because this bug could very well affect other packages too.

If you don't feel like this can be reasonably fixed on our side, feel free to close this.
