From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gsasl: 1.10.0 -> 2.0.1
Date: Sun, 31 Jul 2022 12:18:50 +0000
Message-ID: <184190.c1200413734@nixpkgs.nixlore.dev>
In-Reply-To: <184190@nixpkgs.nixlore.dev>
References: <184190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184190#issuecomment-1200413734
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:
```
builder for '/nix/store/jn8ghlmwvc2q4ks81qn79123kmzh3inn-vmime-0.9.2.drv' failed with exit code 2; last 10 log lines:
        |              ^
  /build/source/src/vmime/security/sasl/SASLContext.cpp:193:15: error: 'GSASL_KERBEROS_V5_INTERNAL_ERROR' was not declared in this scope
    193 |         ERROR(GSASL_KERBEROS_V5_INTERNAL_ERROR)
        |               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  /build/source/src/vmime/security/sasl/SASLContext.cpp:158:14: note: in definition of macro 'ERROR'
    158 |         case x: msg += #x; break;
        |              ^
  make[2]: *** [CMakeFiles/vmime.dir/build.make:2291: CMakeFiles/vmime.dir/src/vmime/security/sasl/SASLContext.cpp.o] Error 1
  make[1]: *** [CMakeFiles/Makefile2:135: CMakeFiles/vmime.dir/all] Error 2
  make: *** [Makefile:156: all] Error 2
```
