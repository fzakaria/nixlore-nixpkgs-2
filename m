From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_setuptoolsCheckPhase:_allow_providing_arguments?= =?utf-8?q?_via_setuptoolsCheckFl=E2=80=A6?=
Date: Sun, 01 Nov 2020 13:19:20 +0000
Message-ID: <102348.c720086969@nixpkgs.nixlore.dev>
In-Reply-To: <102348@nixpkgs.nixlore.dev>
References: <102348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102348#issuecomment-720086969
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no clue if that works with pyobjc or not. When I tried executing the tests with pytest I got a lot of errors.

You can keep it, but realize that as soon as we change the default, all these packages will fail to build because no tests are run anymore. Of course we can keep that for until then, if its unclear how to solve it now.
