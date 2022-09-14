From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qolibri: 2019-07-22 -> 2.1.4
Date: Wed, 14 Sep 2022 09:52:44 +0000
Message-ID: <191139.rc970582596@nixpkgs.nixlore.dev>
In-Reply-To: <191139.patch.9aee5a87d047@nixpkgs.nixlore.dev>
References: <191139@nixpkgs.nixlore.dev> <191139.patch.9aee5a87d047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191139#discussion_r970582596
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qolibri/default.nix b/pkgs/applications/misc/qolibri/default.nix
> @@ -3,20 +3,24 @@
>  
>  mkDerivation {

```suggestion
stdenv.mkDerivation rec {
```
