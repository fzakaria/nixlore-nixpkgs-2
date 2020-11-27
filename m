From: "JesusMtnez" <JesusMtnez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [coursier] Provided Java environment is not being picked up
Date: Fri, 27 Nov 2020 10:42:45 +0000
Message-ID: <105126.c734770321@nixpkgs.nixlore.dev>
In-Reply-To: <105126@nixpkgs.nixlore.dev>
References: <105126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105126#issuecomment-734770321
X-GitHub-Login: JesusMtnez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firstly, I am getting started with `nix`, so my approach may be not correct.

To avoid this error, what I did in my configuration is to override the `jre` version in the package installation, to make sure it uses the JDK version I expect: [code](https://gitlab.com/JesusMtnez/dotfiles/-/blob/main/applications/coursier/default.nix#L4)

That being said, I think you suggestion would generate the situation where you install a tool using one JVM version and make it run in another JVM version (which usually does not generate a problem), but IMHO I would expect that behavior from `nix`.

Let's see what others think about this to learn from this issue.
