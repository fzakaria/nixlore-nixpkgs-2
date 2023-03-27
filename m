From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_43_=E2=86=92_44?=
Date: Mon, 27 Mar 2023 01:03:02 +0000
Message-ID: <218143.c1484318533@nixpkgs.nixlore.dev>
In-Reply-To: <218143@nixpkgs.nixlore.dev>
References: <218143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218143#issuecomment-1484318533
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds like the tracker test failure is not resolved on aarch64-linux ([previous](https://github.com/NixOS/nixpkgs/pull/218143#issuecomment-1464941147)), I saw the test failing on aarch64-linux when triaging  #223279.

```
not ok /libtracker-sparql/batch/direct/statement/insert - Tracker:ERROR:../tests/libtracker-sparql/tracker-batch-test.c:189:assert_photo: assertion failed (tracker_sparql_cursor_get_integer (cursor, 1) == horizontal_res): (-5828991191630217093 == 123)
```

ref: https://gitlab.gnome.org/GNOME/tracker/-/issues/397#note_1703386
ref (not tested): https://gitlab.gnome.org/GNOME/tracker/-/commit/d06090c19ad982467142df858c91ffd0bacfca29.patch
