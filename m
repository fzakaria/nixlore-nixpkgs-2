From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] varnish6/7: updates
Date: Thu, 16 Sep 2021 21:43:36 +0000
Message-ID: <138058.c921275962@nixpkgs.nixlore.dev>
In-Reply-To: <138058@nixpkgs.nixlore.dev>
References: <138058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138058#issuecomment-921275962
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`varnish70` on macos 10.15:

```
http2/cache_http2_panic.c:111:7: error: format specifies type 'intmax_t' (aka 'long') but the argument has type 'int64_t' (aka 'long long') [-Werror,-Wformat]
                    r2->t_window, r2->r_window);
                    ^~~~~~~~~~~~
http2/cache_http2_panic.c:111:21: error: format specifies type 'intmax_t' (aka 'long') but the argument has type 'int64_t' (aka 'long long') [-Werror,-Wformat]
                    r2->t_window, r2->r_window);
                                  ^~~~~~~~~~~~
http2/cache_http2_panic.c:117:25: error: format specifies type 'uintmax_t' (aka 'unsigned long') but the argument has type 'uint64_t' (aka 'unsigned long long') [-Werror,-Wformat]
                            r2->rxbuf->size, r2->rxbuf->tail, r2->rxbuf->head);
                                             ^~~~~~~~~~~~~~~
http2/cache_http2_panic.c:117:42: error: format specifies type 'uintmax_t' (aka 'unsigned long') but the argument has type 'uint64_t' (aka 'unsigned long long') [-Werror,-Wformat]
                            r2->rxbuf->size, r2->rxbuf->tail, r2->rxbuf->head);
                                                              ^~~~~~~~~~~~~~~
4 errors generated.

```
