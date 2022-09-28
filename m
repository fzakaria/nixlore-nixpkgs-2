From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: clean up
Date: Wed, 28 Sep 2022 20:31:08 +0000
Message-ID: <193132.rc982834817@nixpkgs.nixlore.dev>
In-Reply-To: <193132.rc982829259@nixpkgs.nixlore.dev>
References: <193132@nixpkgs.nixlore.dev> <193132.rc982829259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193132#discussion_r982834817
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -243,7 +243,7 @@ rec {
>    toYAML = {}@args: toJSON args;

could be changed to but I don't know if it's necessary
```suggestion
  toYAML = {}: toJSON {};
```
or i guess this works too
```suggestion
  toYAML = toJSON
```
