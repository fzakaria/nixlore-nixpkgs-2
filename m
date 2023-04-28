From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable Nextcloud notify push daemon
Date: Fri, 28 Apr 2023 23:39:18 +0000
Message-ID: <224258.c1528212558@nixpkgs.nixlore.dev>
In-Reply-To: <224258@nixpkgs.nixlore.dev>
References: <224258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224258#issuecomment-1528212558
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Steps to reproduce the behavior:
> 
>     1. Configure and enable Nextcloud
> 
>     2. Enable `services.nextcloud.notify_push.enable`

I have the same and I can't reproduce this issue.

```
Apr 29 01:01:51 hydrogen nextcloud-notify_push-post-start[3769401]: ✓ redis is configured
Apr 29 01:01:51 hydrogen nextcloud-notify_push-post-start[3769401]: ✓ push server is receiving redis messages
Apr 29 01:01:51 hydrogen nextcloud-notify_push-post-start[3769401]: ✓ push server can load mount info from database
Apr 29 01:01:51 hydrogen nextcloud-notify_push-post-start[3769401]: ✓ push server can connect to the Nextcloud server
Apr 29 01:01:51 hydrogen nextcloud-notify_push-post-start[3769401]: ✓ push server is a trusted proxy
Apr 29 01:01:51 hydrogen nextcloud-notify_push-post-start[3769401]: ✓ push server is running the same version as the app
Apr 29 01:01:51 hydrogen nextcloud-notify_push-post-start[3769401]:   configuration saved
```
