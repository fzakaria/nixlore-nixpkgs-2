From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] globalprotect-openconnect: 1.4.1 -> 1.4.5
Date: Tue, 31 May 2022 13:38:05 +0000
Message-ID: <175551.r990468962@nixpkgs.nixlore.dev>
In-Reply-To: <175551@nixpkgs.nixlore.dev>
References: <175551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175551#pullrequestreview-990468962
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I get the same error as the `.tests` check is reporting, so can't test this:

```
       > CMake Error at GPService/cmake_install.cmake:78 (file):
       >   file cannot create directory: /etc/gpservice.  Maybe need administrative
       >   privileges.
       > Call Stack (most recent call first):
       >   cmake_install.cmake:49 (include)
```
