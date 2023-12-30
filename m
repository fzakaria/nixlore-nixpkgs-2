From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ungoogled-chromium: reader mode (opt-in, `chrome://flags`) is missing "Material Icons"
Date: Sat, 30 Dec 2023 22:30:52 +0000
Message-ID: <223796.c1872618468@nixpkgs.nixlore.dev>
In-Reply-To: <223796@nixpkgs.nixlore.dev>
References: <223796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223796#issuecomment-1872618468
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given this is an experimental feature flag (which also seems to be somewhat deprecated now), we don't have any plans to add the fonts to the `ungoogled-chromium` wrapper.

You can, however, fix this by on your system locally, by simply adding `material-icons` (not `material-design-icons`) to your `fonts.packages` like so:

```nix
fonts.packages = with pkgs; [
  material-icons
];
```
