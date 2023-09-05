From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk-gce: install fails on python38 not supported by numpy
Date: Tue, 05 Sep 2023 22:04:05 +0000
Message-ID: <252234.c1707366245@nixpkgs.nixlore.dev>
In-Reply-To: <252234@nixpkgs.nixlore.dev>
References: <252234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252234#issuecomment-1707366245
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium I am not using it. Here is how this is defined (https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L8721). This is precisely why I opened this issue.
```
 google-cloud-sdk-gce = google-cloud-sdk.override {
    python = python38;
    with-gce = true;
  };
```
