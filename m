From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Sun, 03 Sep 2023 15:34:15 +0000
Message-ID: <247766.c1704335997@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1704335997
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least from the nixosTests results, cairo 1.17.6 looks good (edit: also looks good on my laptop).

For the record I intentionally disabled [XML surface](https://gitlab.freedesktop.org/cairo/cairo/-/merge_requests/446) and [GL support](https://gitlab.freedesktop.org/cairo/cairo/-/merge_requests/287), these are all removed in 1.17.8 in the linked MRs. This also means I dropped expat and libGL from the propagate list. The Tee surface will be moved [from disabled to auto](https://gitlab.freedesktop.org/cairo/cairo/-/commit/77cdde124a250e1ac2a4c6a38a8092c5143c0583) in 1.17.8 so I am building that

My laptop is (finally) now on 58d8361cf9f04f3427b1cc1039784987f313ec1c !
![](https://github.com/NixOS/nixpkgs/assets/20080233/3fe1b7d4-3b6e-4afc-8985-677b4b9770fe)
