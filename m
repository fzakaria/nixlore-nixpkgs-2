From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-tour: build fails to find generated resources
Date: Sun, 28 Feb 2021 13:32:52 +0000
Message-ID: <114659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114659
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`gnome-tour` fails to compile with 

```

error: couldn't read /build/gnome-tour-3.38.0/build/data/resources.gresource: No such file or directory (os error 2)
 --> src/static_resources.rs:9:21
  |
9 |     let res_bytes = include_bytes!("/build/gnome-tour-3.38.0/build/data/resources.gresource");
  |                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  |
  = note: this error originates in a macro (in Nightly builds, run with -Z macro-backtrace for more info)

error: aborting due to previous error

error: could not compile `gnome-tour`
```

**Additional context**
See https://github.com/NixOS/nixpkgs/pull/112804#issuecomment-787451363 for a possible cause.

**Notify maintainers**
cc @worldofpeace @danieldk @jtojnar (sorry for notifying you here and in the PR!)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114659
