From: "alex-robbins" <alex-robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_GNOME_Tweaks_=E2=80=9CSuspend_when_lid_is_closed=E2=80=9D_b?= =?utf-8?q?roken?=
Date: Fri, 01 Oct 2021 09:34:20 +0000
Message-ID: <136066.c932074823@nixpkgs.nixlore.dev>
In-Reply-To: <136066@nixpkgs.nixlore.dev>
References: <136066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136066#issuecomment-932074823
X-GitHub-Login: alex-robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even if you have python modules linked to your system profile, Python still should not pick them up. Unless something is contaminating the PYTHONPATH environment variable.

Oh yeah, I forgot. It's me. I'm the one contaminating the `PYTHONPATH`. I did it on purpose a while ago and it didn't occur to me that that's why my exception was different than yours, or I wouldn't have left my previous comment in the first place.

> By default, only executables in package’s `bin/` directory are wrapped:

Oh, I see. Thanks.
