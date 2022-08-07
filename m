From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny-desktop: init at 2.1.1
Date: Sun, 07 Aug 2022 20:49:38 +0000
Message-ID: <185427.r1064467117@nixpkgs.nixlore.dev>
In-Reply-To: <185427@nixpkgs.nixlore.dev>
References: <185427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185427#pullrequestreview-1064467117
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm going to approve this but for some reason I can't connect to any servers while, for instance, nheko works just fine. Could be something on my end, though.

![image](https://user-images.githubusercontent.com/22211000/183310417-31c05d02-fb6b-4970-8531-765c6e82a099.png)

It also prints out this while running:
```
[azahi@melian:~/.cache/nixpkgs-review/pr-185427-3]$ ./results/cinny-desktop/bin/cinny
Could not determine the accessibility bus address

(process:40015): GLib-GIO-CRITICAL **: 23:43:09.149: g_task_get_cancellable: assertion 'G_IS_TASK (task)' failed
```

Reviewed-by: azahi <azahi@users.noreply.github.com>
