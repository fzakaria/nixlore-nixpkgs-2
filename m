From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starboard: 0.9.1 -> 0.9.2
Date: Mon, 15 Feb 2021 09:30:12 +0000
Message-ID: <113182.c779089231@nixpkgs.nixlore.dev>
In-Reply-To: <113182@nixpkgs.nixlore.dev>
References: <113182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113182#issuecomment-779089231
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113182` at 280af4d8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- starboard <https://gist.github.com/4ec25018e77468c7e3017052c24a26cf>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/networking/cluster/starboard/default.nix:20:3:
```
   |
20 |   buildFlagsArray = [
   |   ^
```
