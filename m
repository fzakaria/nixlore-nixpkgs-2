From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: 11.5 -> 11.6 and gcc11
Date: Thu, 21 Apr 2022 02:15:29 +0000
Message-ID: <169484.c1104636628@nixpkgs.nixlore.dev>
In-Reply-To: <169484@nixpkgs.nixlore.dev>
References: <169484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169484#issuecomment-1104636628
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Colmap has been failing since `gcc10 -> gcc11`.
Tensorflow [has been](https://hercules-ci.com/accounts/github/SomeoneSerge/derivations/%2Fnix%2Fstore%2Fl68cll95apls11wg91bnxldb69dv38p2-tensorflow-gpu-2.8.0.drv/log?via-job=2f1c5401-ff19-437f-9f56-c5c47dba1e10) failing with this `std::__throw_bad_array_new_length()@GLIBCXX_3.4.29` too
