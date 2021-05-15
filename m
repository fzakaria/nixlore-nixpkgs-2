From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_Set_resolveconf_to_localhost_only_when_the_user?= =?utf-8?q?_does_not_specify_any_=E2=80=A6?=
Date: Sat, 15 May 2021 13:25:23 +0000
Message-ID: <122843.c841658868@nixpkgs.nixlore.dev>
In-Reply-To: <122843@nixpkgs.nixlore.dev>
References: <122843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122843#issuecomment-841658868
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In other words, assuming we keep this automagic, in cases like yours I'd expect the configuration explicitly sets `useLocalResolver` to false.

Your approach would make sense perhaps if we additionally made the option internal, or some such "larger" change of what's being done here.
