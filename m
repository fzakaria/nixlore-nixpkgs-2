From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud-notify-push: init at 0.5.0
Date: Sun, 19 Feb 2023 00:56:24 +0000
Message-ID: <201780.c1435804404@nixpkgs.nixlore.dev>
In-Reply-To: <201780@nixpkgs.nixlore.dev>
References: <201780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201780#issuecomment-1435804404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Ah, forgot that already. I think I am going to add a setting for that after this PR got merged.~~

ToDo for myself:
- add option to automatically enable redis for nextcloud
- add a option to use networking.hosts to directory connet to nginx when no static ip for trusted_proxies can be set and configure nextcloud trusted_proxies for localhost

```
'trusted_proxies' => array('127.0.0.1', '::1'),
```

Edit: Please see https://github.com/SuperSandro2000/nixpkgs/commit/f420c3649524e9cdb84205e2d3c83dd42f3aa1fe for an initial implementation of those options. Feedback and cherry-picking is welcome.
