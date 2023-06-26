From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaylink: 5.6.1-59.184 -> 5.7.0-61.129
Date: Mon, 26 Jun 2023 10:53:59 +0000
Message-ID: <232415.r1498226701@nixpkgs.nixlore.dev>
In-Reply-To: <232415@nixpkgs.nixlore.dev>
References: <232415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232415#pullrequestreview-1498226701
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me but it says I have to agree some eula before downloading, how can I fix this to test the package? 
```
***
In order to install the DisplayLink drivers, you must first
comply with DisplayLink's EULA and download the binaries and
sources from here:

https://www.synaptics.com/products/displaylink-graphics/downloads/ubuntu-5.7

Once you have downloaded the file, please use the following
commands and re-run the installation:

mv $PWD/"DisplayLink USB Graphics Software for Ubuntu5.7-EXE.zip" $PWD/displaylink-570.zip
nix-prefetch-url file://$PWD/displaylink-570.zip

***
```
