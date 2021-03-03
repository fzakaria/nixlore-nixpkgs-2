From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Remove google_default_client_{id,secret}
Date: Wed, 03 Mar 2021 12:17:17 +0000
Message-ID: <114977.c789673692@nixpkgs.nixlore.dev>
In-Reply-To: <114977@nixpkgs.nixlore.dev>
References: <114977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114977#issuecomment-789673692
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might also want to apply this patch: https://git.archlinux.org/svntogit/packages.git/tree/trunk/use-oauth2-client-switches-as-default.patch?id=3a82378691710ede4ec4ea7a701773747767d41c

https://git.archlinux.org/svntogit/packages.git/commit/?id=3a82378691710ede4ec4ea7a701773747767d41c
```diff
+  # Use the --oauth2-client-id= and --oauth2-client-secret= switches for
+  # setting GOOGLE_DEFAULT_CLIENT_ID and GOOGLE_DEFAULT_CLIENT_SECRET at
+  # runtime -- this allows signing into Chromium without baked-in values
+  patch -Np1 -i ../use-oauth2-client-switches-as-default.patch
```

Thoughts?
