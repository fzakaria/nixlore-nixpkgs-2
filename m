From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] thunderbird, thunderbird-bin: 78.10.2 -> 78.11.0
Date: Fri, 04 Jun 2021 08:48:21 +0000
Message-ID: <125624.c854491866@nixpkgs.nixlore.dev>
In-Reply-To: <125624@nixpkgs.nixlore.dev>
References: <125624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125624#issuecomment-854491866
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125624` at a593d12c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- thunderbird (thunderbird-78)

  1 package built successfully:

- thunderbird-bin (thunderbird-bin-78)

  3 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/networking/mailreaders/thunderbird/default.nix:10:3:
```
   |
10 | , fetchpatch
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/mailreaders/thunderbird/default.nix:154:5:
```
    |
154 |     ./no-buildconfig.patch
    |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

zip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/mailreaders/thunderbird/default.nix:105:3:
```
    |
105 |   buildInputs = [
    |   ^
```
--------

Result of `nixpkgs-review pr 125624` at a593d12c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- thunderbird (thunderbird-78)

  1 package built successfully:

- thunderbird-bin (thunderbird-bin-78)
