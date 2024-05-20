From: "Saiv46" <Saiv46@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome.nautilus: No thumbnails for heic/heif files
Date: Mon, 20 May 2024 10:30:54 +0000
Message-ID: <164021.c2120161608@nixpkgs.nixlore.dev>
In-Reply-To: <164021@nixpkgs.nixlore.dev>
References: <164021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164021#issuecomment-2120161608
X-GitHub-Login: Saiv46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Shouldn't this be included in package itself? Or maybe as `heif-thumbnailer` like other distributions did

```
environment.systemPackages = [ pkgs.libheif pkgs.libheif.out ];
environment.pathsToLink = [ "share/thumbnailers" ];
```
