From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switch-to-configuration: Document and test handling of socket-activated services
Date: Sun, 27 Feb 2022 20:17:48 +0000
Message-ID: <161838.rc815486740@nixpkgs.nixlore.dev>
In-Reply-To: <161838.patch.1def55752515@nixpkgs.nixlore.dev>
References: <161838@nixpkgs.nixlore.dev> <161838.patch.1def55752515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161838#discussion_r815486740
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/unit-handling.section.md b/nixos/doc/manual/development/unit-handling.section.md
> @@ -48,10 +48,11 @@ checks:
>      If the flag is enabled, the unit is **stop**ped and then **start**ed. If

while you're at it, could you please also change 

```diff
-  - The rest of the behavior is decided whether the unit has `X-StopIfChanged`
-     in the `[Service]` section set (exposed via
+  - Further behavior depends on the unit having `X-StopIfChanged` set in the
+    `[Service]` section (exposed via
```

on line 44-45 (cannot mark it here as it doesn't belong to the change)
