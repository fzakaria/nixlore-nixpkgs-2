From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lighttable: Remove
Date: Wed, 15 Jun 2022 10:37:39 +0000
Message-ID: <177745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177745
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last updated in 2016, depends on deprecated gnome2 and fails to start
without warning/error:

```
$ lighttable ; echo $?
0
$ coredumpctl list -1
TIME                           PID  UID GID SIG     COREFILE EXE                                                                                       SIZE
Wed 2022-06-15 12:24:50 EET 501223 1000 100 SIGSEGV present  /nix/store/9kk7yx3n7a896x40ypr7w4kzya8b0mc9-lighttable-0.8.1/share/LightTable/LightTable 71.4M
```

See #39976.

@matejc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/177745
base-commit: 068011475527fe8a211f2515ba4bf2b76ca74a73
