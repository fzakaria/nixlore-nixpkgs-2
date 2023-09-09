From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between multiple packages' LICENSE file
Date: Sat, 09 Sep 2023 19:48:26 +0000
Message-ID: <254265.c1712587857@nixpkgs.nixlore.dev>
In-Reply-To: <254265@nixpkgs.nixlore.dev>
References: <254265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254265#issuecomment-1712587857
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gilice Looks like this bug only occurs when these packages are defined with home-manager:
```nix
home-manager.users.myuser.home.packages = with pkgs;  [
  flutter
  xmlformat
];
```
