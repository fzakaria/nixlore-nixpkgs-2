From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix pyspnego
Date: Tue, 16 Aug 2022 13:28:08 +0000
Message-ID: <186903.rc946778367@nixpkgs.nixlore.dev>
In-Reply-To: <186903.patch.305e198d796f@nixpkgs.nixlore.dev>
References: <186903@nixpkgs.nixlore.dev> <186903.patch.305e198d796f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186903#discussion_r946778367
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/k5test/fix-paths.patch b/pkgs/development/python-modules/k5test/fix-paths.patch
> @@ -26,97 +26,100 @@ index e289fac..e2f486a 100644
> [...]
> -+            ('kdb5_util', 'kdb5_util', '@krb5Full@/bin/kdb5_util'),
> -+            ('krb5kdc', 'krb5kdc', '@krb5Full@/bin/kdb5kdc'),
> -+            ('kadmin', 'kadmin', '@krb5Full@/bin/admin'),
> -+            ('kadmin_local', 'kadmin.local', '@krb5Full@/bin/kadmin.local'),
> -+            ('kadmind', 'kadmind', '@krb5Full@/bin/kadmind'),
> -+            ('kprop', 'kprop', '@krb5Full@/bin/kprop'),
> -+            ('_kinit', 'kinit', '@krb5Full@/bin/kinit'),
> -+            ('_klist', 'klist', '@krb5Full@/bin/klist'),

I would prefer taking those from PATH, too when possible.
