From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/52] xfce: update to version 4.16
Date: Mon, 01 Mar 2021 22:20:27 +0000
Message-ID: <114567.c788342719@nixpkgs.nixlore.dev>
In-Reply-To: <114567@nixpkgs.nixlore.dev>
References: <114567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114567#issuecomment-788342719
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have found a fix for it: we have to allow checking parent sources when looking up the mousepad schema when the function `g_settings_schema_source_lookup` is called.

[Reported upstream](https://gitlab.xfce.org/apps/mousepad/-/issues/101).
