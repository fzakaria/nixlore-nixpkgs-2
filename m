From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: 1.13.1.41 -> 1.14.1.32
Date: Mon, 08 Nov 2021 16:22:39 +0000
Message-ID: <145066.rc744886893@nixpkgs.nixlore.dev>
In-Reply-To: <145066.rc744715186@nixpkgs.nixlore.dev>
References: <145066@nixpkgs.nixlore.dev> <145066.rc744715186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145066#discussion_r744886893
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/synergy/macos_build_fix.patch b/pkgs/applications/misc/synergy/macos_build_fix.patch
> @@ -1,20 +1,29 @@
> [...]
> +@@ -20,10 +20,6 @@
> + #import <Foundation/Foundation.h>
> + #import <CoreData/CoreData.h>
> + #import <Cocoa/Cocoa.h>
> +-#import <UserNotifications/UNNotification.h>
> +-#import <UserNotifications/UNUserNotificationCenter.h>
> +-#import <UserNotifications/UNNotificationContent.h>
> +-#import <UserNotifications/UNNotificationTrigger.h>

Yep, I'll send in a patch upstream. It just needs to be made conditional, like the code which uses the imported headers already is.
