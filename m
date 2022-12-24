From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] classicube: add .desktop file
Date: Sat, 24 Dec 2022 11:37:04 +0000
Message-ID: <207282.c1364514948@nixpkgs.nixlore.dev>
In-Reply-To: <207282@nixpkgs.nixlore.dev>
References: <207282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207282#issuecomment-1364514948
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not exactly sure how to test this

you could copy the files to your configuration directory and then add it to your package list. So, for example,

1. Create a directory called 'classicube' in your configuration directory
2. Go to the "files changed" tab
3. Click the three dots then "view file" to see the entire file
5. Copy the default.nix file and the three patch files to the previously made directory
6. add `(pkgs.callPackage ./path/to/classicube {})` to your systemPackages (or home.packages for home-manager)
7. rebuild and switch (depending on what DE you are using, you may need to relog to refresh the application list)
