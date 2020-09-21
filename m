From: "meithecatte" <meithecatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustscan: 1.8.0 -> 1.10.1
Date: Mon, 21 Sep 2020 20:12:23 +0000
Message-ID: <98410.c696346550@nixpkgs.nixlore.dev>
In-Reply-To: <98410@nixpkgs.nixlore.dev>
References: <98410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98410#issuecomment-696346550
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on NixOS. This seems to be because one of the tests got split. I am currently testing this change:

```suggestion
-    "--skip=parse_correct_ips_or_hosts"
+    "--skip=parse_correct_host_addresses"
```
