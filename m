From: "pmenke-de" <pmenke-de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapysdr: fix CMAKE_INSTALL_LIBDIR for runtime module loading
Date: Fri, 30 Jul 2021 16:31:37 +0000
Message-ID: <129576.c890007455@nixpkgs.nixlore.dev>
In-Reply-To: <129576@nixpkgs.nixlore.dev>
References: <129576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129576#issuecomment-890007455
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is a work-around that will work but a proper fix is to change the code to [join paths as paths](https://en.cppreference.com/w/cpp/filesystem/path/operator_slash) instead of string concatenation.
> 
> See also https://github.com/jtojnar/cmake-snips#assuming-cmake_install_dir-is-relative-path for more information.

Upstream accepted a corresponding fix (pothosware/SoapySDR#321) and provided it in release v0.8.1 (PR #132090).
