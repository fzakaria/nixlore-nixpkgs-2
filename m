From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Wed, 19 Oct 2022 21:28:08 +0000
Message-ID: <186112.c1284592993@nixpkgs.nixlore.dev>
In-Reply-To: <186112@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#issuecomment-1284592993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On linux it tries to download some archive which is forbidden in the sandbox:

``` 
-- Using src='https://github.com/manticoresoftware/re2/archive/2015-06-01.zip'
CMake Error at re2-subbuild/re2-populate-prefix/src/re2-populate-stamp/download-re2-populate.cmake:170 (message):
  Each download failed!
    error: downloading 'https://github.com/manticoresoftware/re2/archive/2015-06-01.zip' failed
          status_code: 6
          status_string: "Couldn't resolve host name"
          log:
          --- LOG BEGIN ---
          Could not resolve host: github.com
  Closing connection 0
```
