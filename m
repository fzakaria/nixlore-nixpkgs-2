From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marvin: 22.13.0 -> 23.4.0
Date: Fri, 13 Jan 2023 10:00:11 +0000
Message-ID: <192219.c1381579040@nixpkgs.nixlore.dev>
In-Reply-To: <192219@nixpkgs.nixlore.dev>
References: <192219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192219#issuecomment-1381579040
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
No suitable Java Virtual Machine could be found on your system.
The version of the JVM must be at least 11 and at most 17.
Please define INSTALL4J_JAVA_HOME to point to a suitable JVM.
```

Not a regression, but shouldn't we pin jre to a correct version?

https://github.com/NixOS/nixpkgs/blob/0fb5ca33ac62c68a00bd68900d79320c9bfc99e5/pkgs/applications/science/chemistry/marvin/default.nix#L23-L24
