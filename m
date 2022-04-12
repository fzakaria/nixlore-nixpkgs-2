From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roundcubePlugins.carddav: v3.0.3 -> v4.3.0
Date: Tue, 12 Apr 2022 15:20:25 +0000
Message-ID: <162559.c1096867346@nixpkgs.nixlore.dev>
In-Reply-To: <162559@nixpkgs.nixlore.dev>
References: <162559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162559#issuecomment-1096867346
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
services.roundcube = {
  package = pkgs.roundcube.withPlugins (plugins: [
    plugins.carddav
  ]);
 plugins = [
   "carddav"
 ];
};
```
