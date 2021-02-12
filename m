From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtsp-simple-server: 0.14.0 -> 0.14.1
Date: Fri, 12 Feb 2021 00:33:45 +0000
Message-ID: <112829.c777888908@nixpkgs.nixlore.dev>
In-Reply-To: <112829@nixpkgs.nixlore.dev>
References: <112829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112829#issuecomment-777888908
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112829` at 60e0cc8c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- rtsp-simple-server <https://gist.github.com/46da42488eb0ac5ba12dfc4889f5cf8d>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/servers/rtsp-simple-server/default.nix:22:3:
```
   |
22 |   buildFlagsArray = [
   |   ^
```
