From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: httping fails to build
Date: Sat, 26 Nov 2022 00:12:28 +0000
Message-ID: <202946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202946
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/29zy295s47w7nlx0bd8d82kiyp883spk-httping-2.9.drv' failed with exit code 2;
       last 10 log lines:
       > void update_stats(stats_t *resolve, stats_t *connect, stats_t *request, stats_t *total, stats_t *ssl_setup, int n_ok, int n_fail, const char *last_connect_str, const char *fp, char use_tfo, char dg, stats_t *st_to, stats_t *tcp_rtt_stats, int re_tx, int pmtu, int tos, stats_t *close_st, stats_t *t_write, int n_cookies, char abbreviate, stats_t *stats_header_size)
       >                                                                                                                                                                                                                                 ^
       > nc.c:738:244: warning: unused parameter 're_tx' [-Wunused-parameter]
       > void update_stats(stats_t *resolve, stats_t *connect, stats_t *request, stats_t *total, stats_t *ssl_setup, int n_ok, int n_fail, const char *last_connect_str, const char *fp, char use_tfo, char dg, stats_t *st_to, stats_t *tcp_rtt_stats, int re_tx, int pmtu, int tos, stats_t *close_st, stats_t *t_write, int n_cookies, char abbreviate, stats_t *stats_header_size)
       >                                                                                                                                                                                                                                                    ^
       > nc.c:738:255: warning: unused parameter 'pmtu' [-Wunused-parameter]
       > void update_stats(stats_t *resolve, stats_t *connect, stats_t *request, stats_t *total, stats_t *ssl_setup, int n_ok, int n_fail, const char *last_connect_str, const char *fp, char use_tfo, char dg, stats_t *st_to, stats_t *tcp_rtt_stats, int re_tx, int pmtu, int tos, stats_t *close_st, stats_t *t_write, int n_cookies, char abbreviate, stats_t *stats_header_size)
       >                                                                                                                                                                                                                                                               ^
       > 4 warnings and 1 error generated.
       > make: *** [<builtin>: nc.o] Error 1
       For full logs, run 'nix log /nix/store/29zy295s47w7nlx0bd8d82kiyp883spk-httping-2.9.drv'.
error: 1 dependencies of derivation '/nix/store/l44iyn6hij0bk9y3hzdcxmkl4j0lqg8b-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cphasgk20rb6284d9sd80vh92cx0si2h-darwin-system-23.05.20221125.32802ab+darwin4.6349b99.drv' failed to build
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202946
