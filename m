From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 16.2.6 -> 16.2.7
Date: Thu, 30 Dec 2021 01:56:24 +0000
Message-ID: <149766.c1002840068@nixpkgs.nixlore.dev>
In-Reply-To: <149766@nixpkgs.nixlore.dev>
References: <149766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149766#issuecomment-1002840068
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 I have been unable to upgrade my system since this change,
```
error: builder for '/nix/store/bwy3ihns8m4rbdzrn1j66mmv9gflkrx0-ceph-16.2.7.drv' failed with exit code 2;
       last 10 log lines:
       >       |
       > /build/ceph-16.2.7/src/rgw/rgw_kms.cc:82: note: 'r' was declared here
       >    82 |  void *r;
       >       |
       > /build/ceph-16.2.7/src/rgw/rgw_amqp.cc: In function 'std::string rgw::amqp::to_string(amqp_status_enum)':
       > /build/ceph-16.2.7/src/rgw/rgw_amqp.cc:261:10: warning: enumeration value 'AMQP_STATUS_SSL_SET_ENGINE_FAILED' not handled in switch [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wswitch-Wswitch8;;]
       >   261 |   switch (s) {
       >       |          ^
       > [ 59%] Built target rgw_common
       > make: *** [Makefile:146: all] Error 2
       For full logs, run 'nix log /nix/store/bwy3ihns8m4rbdzrn1j66mmv9gflkrx0-ceph-16.2.7.drv'.
```
