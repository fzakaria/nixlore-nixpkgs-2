From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mercurial: 5.9.3 -> 6.0.1, enable check phase
Date: Sat, 08 Jan 2022 09:24:02 +0000
Message-ID: <146451.c1007921841@nixpkgs.nixlore.dev>
In-Reply-To: <146451@nixpkgs.nixlore.dev>
References: <146451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146451#issuecomment-1007921841
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another error:
```
running 980 tests using 24 parallel processes
ssssssss...............s..s..s..s............s..ss.s..s....sss.........ss.........s....s............s......s.s.....s..s..s.s............s..s.......ss...............s.........................s..........................$
--- /build/mercurial-6.0.1/tests/test-issue6528.t
+++ /build/mercurial-6.0.1/tests/test-issue6528.t.err
@@ -392,7 +392,6 @@
   $ hg up 3
   1 files updated, 0 files merged, 1 files removed, 0 files unresolved
   $ hg st
-  M b.txt
   $ hg debugrevlogindex b.txt
      rev linkrev nodeid       p1           p2
        0       2 05b806ebe5ea 000000000000 000000000000

ERROR: test-issue6528.t output changed
!..............s.....................s...................................................s.....s..s......s......s......s................s........................................s..................s........s...........$
```
