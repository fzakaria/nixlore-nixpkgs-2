From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotrue-supabase: 2.47.1 -> 2.67.1
Date: Mon, 13 Mar 2023 03:35:39 +0000
Message-ID: <217138.c1465460595@nixpkgs.nixlore.dev>
In-Reply-To: <217138@nixpkgs.nixlore.dev>
References: <217138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217138#issuecomment-1465460595
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least the ldflags needs to be fixed I guess, passthru.tests is failing right now

```diff
-    "-X=github.com/netlify/gotrue/internal/utilities.Version=${version}"
+    "-X=github.com/supabase/gotrue/internal/utilities.Version=${version}"
```

https://github.com/supabase/gotrue/commit/4f5c2f6801c4fddd37cf6abbbd67eaa6897eb5cc
