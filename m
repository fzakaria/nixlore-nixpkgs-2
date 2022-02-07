From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linthesia: init at 0.8.0
Date: Mon, 07 Feb 2022 08:17:05 +0000
Message-ID: <157455.c1031185977@nixpkgs.nixlore.dev>
In-Reply-To: <157455@nixpkgs.nixlore.dev>
References: <157455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157455#issuecomment-1031185977
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if this log is related to the noise:
```
(process:2388069): GLib-GObject-CRITICAL **: 09:11:42.214: g_object_set_qdata_full: assertion 'quark > 0' failed
```

Anyway, I suggest you try the commit atop current nixpkgs master as well.
