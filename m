From: "edbentley" <edbentley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiowaveform: init at 1.4.2
Date: Wed, 02 Dec 2020 18:57:00 +0000
Message-ID: <101947.c737429136@nixpkgs.nixlore.dev>
In-Reply-To: <101947@nixpkgs.nixlore.dev>
References: <101947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101947#issuecomment-737429136
X-GitHub-Login: edbentley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 How are you running the tests? When I run `nix-build -A audiowaveform` it shows as passed to me?

```
Running tests...
/nix/store/z7qvx6wbvmjvs767g06h03pkzr5aqn6i-cmake-3.18.2/bin/ctest --force-new-ctest-process
Test project /private/var/folders/bh/4nbf2dn14wn3ztnrbrqn11l80000gn/T/nix-build-audiowaveform-1.4.2.drv-0/source/build
    Start 1: audiowaveform_tests
1/1 Test #1: audiowaveform_tests ..............   Passed    6.03 sec

100% tests passed, 0 tests failed out of 1
```
