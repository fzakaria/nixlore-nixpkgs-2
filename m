From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.2.12 -> 1.2.13
Date: Mon, 17 Oct 2022 06:05:32 +0000
Message-ID: <196167.c1280333184@nixpkgs.nixlore.dev>
In-Reply-To: <196167@nixpkgs.nixlore.dev>
References: <196167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196167#issuecomment-1280333184
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm:
```
$ nix-prefetch-url https://www.zlib.net/fossils/zlib-1.2.13.tar.gz |  xargs nix hash to-sri --type sha256 | cat
path is '/nix/store/8dqk7dzy3jbvs557k3381x1wlwrpnyba-zlib-1.2.13.tar.gz'
sha256-xS3K0fQGl3ZJh+bg3Pj5Z5JNa9YiIOKYXfAN9wcuYYw=
```
Looks like I'm catpcha'd:
```
$ head -n 100 /nix/store/8dqk7dzy3jbvs557k3381x1wlwrpnyba-zlib-1.2.13.tar.gz
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Captcha</title>
    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.6/css/bootstrap.min.css"
          integrity="sha384-1q8mTJOASx8j1Au+a5WDVnPi2lkFfwwEAa8hDDdjZlpLegxhjVME1fgjWPGmkzs7"
          crossorigin="anonymous">
    <link href="data:image/x-icon;base64,iVBORw0KGgoAAAANSUhEUgAAABAAAAAQEAYAAABPYyMiAAAABmJLR0T///////8JWPfcAAAACXBIWXMAAABIAAAASABGyWs+AAAAF0lEQVRIx2NgGAWjYBSMglEwCkbBSAcACBAAAeaR9cIAAAAASUVORK5CYII="
          rel="icon" type="image/x-icon"/>
    <link href="https://fonts.googleapis.com/css?family=Noto+Sans"
          rel="stylesheet">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>

    <script src="https://www.google.com/recaptcha/api.js?hl=en"
            async defer>
    </script>
...
```
Apologies for the noise.
