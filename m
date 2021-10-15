From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_40_=E2=86=92_41?=
Date: Fri, 15 Oct 2021 07:34:51 +0000
Message-ID: <139144.c944068254@nixpkgs.nixlore.dev>
In-Reply-To: <139144@nixpkgs.nixlore.dev>
References: <139144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139144#issuecomment-944068254
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-unstable` is now broken for me, too.

```
running tests
ninja: Entering directory `/build/tracker-3.2.0/build'
ninja: no work to do.
 1/33 tracker:functional / fts-functions                      OK               0.89s
 2/33 tracker:functional / sparql-bugs                        OK               0.92s
 3/33 tracker:functional / query                              OK               1.32s
 4/33 tracker:functional / group-concat                       OK               0.68s
 5/33 tracker:functional / coalesce                           OK               0.77s
 6/33 tracker:functional / insertion                          OK               1.84s
 7/33 tracker:functional / distance                           OK               0.73s
 8/33 tracker:functional / graph                              OK               0.92s
 9/33 tracker:functional / collation                          OK               0.70s
10/33 tracker:functional / notifier                           OK               1.02s
11/33 tracker:functional / concurrent-query                   OK               1.49s
12/33 tracker:functional / ontology-rollback                  OK               0.47s
13/33 tracker:functional+ipc / bus-query-cancellation         OK               0.40s
14/33 tracker:gvdb / gvdb                                     OK               0.01s
15/33 tracker:common / file-utils                             OK               0.01s
16/33 tracker:common / utils                                  OK               0.01s
17/33 tracker:data / crc32                                    OK               0.02s
18/33 tracker:data / ontology-change                          OK               0.58s
19/33 tracker:data / ontology-error                           OK               0.03s
20/33 tracker:data / sparql-blank                             OK               0.07s
21/33 tracker:functional / cli                                OK               1.74s
22/33 tracker:data / insert-or-replace                        OK               0.37s
23/33 tracker:functional / ontology-changes                   OK               2.60s
24/33 tracker:functional / portal                             OK               2.89s
25/33 tracker:fts / fts                                       OK               0.39s
26/33 tracker:resource / resource                             FAIL             0.12s   killed by signal 6 SIGABRT
>>> MALLOC_PERTURB_=186 LANG=en_US.UTF8 TRACKER_LANGUAGE_STOP_WORDS_DIR=/build/tracker-3.2.0/src/libtracker-common/stop-words /build/tracker-3.2.0/build/tests/libtracker-sparql/tracker-resource-test
 ✀
stdout:
# random seed: R02S9bb64c7f3a28fd1d4cbc9738781ee4e8
# Testing Tracker resource abstraction
1..6
# Start of libtracker-sparql tests
# Start of tracker-resource tests
ok 1 /libtracker-sparql/tracker-resource/get_empty
Bail out! Tracker:ERROR:../tests/libtracker-sparql/tracker-resource-test.c:61:test_resource_get_set_simple: 'tracker_resource_get_first_double (resource, "http://example.com/1") == 0.6' should be TRUE
stderr:
**
Tracker:ERROR:../tests/libtracker-sparql/tracker-resource-test.c:61:test_resource_get_set_simple: 'tracker_resource_get_first_double (resource, "http://example.com/1") == 0.6' should be TRUE


27/33 tracker:data+slow / ontology                            OK               3.64s
28/33 tracker:data / service                                  OK               5.40s
29/33 tracker:data+slow / sparql                              OK               6.75s
30/33 tracker:sparql / sparql                                 OK               0.44s
31/33 tracker:sparql / statement                              OK               0.57s
32/33 tracker:examples / endpoint                             OK               0.59s
33/33 tracker:sparql / fd                                     OK               0.91s

Summary of Failures:

26/33 tracker:resource / resource                     FAIL             0.12s   killed by signal 6 SIGABRT


Ok:                 32
Expected Fail:      0
Fail:               1
Unexpected Pass:    0
Skipped:            0
Timeout:            0

Full log written to /build/tracker-3.2.0/build/meson-logs/testlog.txt
builder for '/nix/store/d67j41d88js80c6rvk7d6fpap7ilmczd-tracker-3.2.0.drv' failed with exit code 1
cannot build derivation '/nix/store/yw942n07506d9gfkcxc2j0mz83i15j39-gtk+3-3.24.30.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vh65pnvg2h1rv5gcm6kbrk0y4cwbvv77-steam-usr-multi.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xv3xrn6fs6w2pyds8dh9hvwcp8vs2sg2-steam-fhs.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1ivxvf5svrz2k27bgcrz0a5k1hfiwm3d-steam.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2g1vib9a53hlx3vn5qkgnlpm8c9mpvp5-steam.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5qyk5w68qbq5cl0adgp05pzwr0ynxgh7-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r911pdavjdg67sfpi19cqkab2nkc34qp-nixos-system-venus-21.11.git.7366ad6608f.drv': 1 dependencies couldn't be built
error: build of '/nix/store/r911pdavjdg67sfpi19cqkab2nkc34qp-nixos-system-venus-21.11.git.7366ad6608f.drv' failed
```
