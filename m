From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/52] xfce: update to version 4.16
Date: Mon, 01 Mar 2021 16:49:24 +0000
Message-ID: <114567.c788099847@nixpkgs.nixlore.dev>
In-Reply-To: <114567@nixpkgs.nixlore.dev>
References: <114567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114567#issuecomment-788099847
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mousepad` is not working for me:

``` console
$ result/bin/mousepad 

(process:25308): GLib-GIO-CRITICAL **: 13:48:25.458: g_settings_schema_list_keys: assertion 'schema != NULL' failed

(process:25308): GLib-GIO-CRITICAL **: 13:48:25.458: g_settings_schema_list_children: assertion 'schema != NULL' failed
Segmentation fault (core dumped)
```
