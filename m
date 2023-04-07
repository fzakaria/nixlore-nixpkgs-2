From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 6.10.1 -> 6.11.0, signal-desktop-beta: 6.11.0-beta.2 -> 6.12.0-beta.1
Date: Fri, 07 Apr 2023 11:14:25 +0000
Message-ID: <222980.r1376102769@nixpkgs.nixlore.dev>
In-Reply-To: <222980@nixpkgs.nixlore.dev>
References: <222980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222980#pullrequestreview-1376102769
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
{ callPackage }: builtins.mapAttrs (pname: attrs: callPackage ./generic.nix (attrs // { inherit pname; })) {
  signal-desktop = {
    dir = "Signal";
    version = "6.13.0";
    hash = "sha256-YnWPrbC5p/Y4gTfKjcBNP86wrD031RtEJb3gQt1GqU8=";
  };
  signal-desktop-beta = {
    dir = "Signal Beta";
    version = "6.14.0-beta.1";
    hash = "sha256-17yMRCuWcg/H+HdTg+x24FGryMftE2iYpJCR5Waauwc=";
  };
}
```
