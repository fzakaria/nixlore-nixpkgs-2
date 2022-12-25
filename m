From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: add www-react plugin
Date: Sun, 25 Dec 2022 23:13:16 +0000
Message-ID: <204520.c1364751407@nixpkgs.nixlore.dev>
In-Reply-To: <204520@nixpkgs.nixlore.dev>
References: <204520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204520#issuecomment-1364751407
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this plugin work for you at all?
After enabling it I just get a blank page.

```diff
diff --git a/nixos/eve/modules/buildbot/master.py b/nixos/eve/modules/buildbot/master.py
index 0b366728..7acf19cc 100644
--- a/nixos/eve/modules/buildbot/master.py
+++ b/nixos/eve/modules/buildbot/master.py
@@ -148,7 +148,8 @@ def build_config() -> dict[str, Any]:
                 util.AnyControlEndpointMatcher(role="admins"),
             ],
         ),
-        "plugins": dict(waterfall_view={}, console_view={}, grid_view={}),                            
+        #"plugins": dict(waterfall_view={}, console_view={}, grid_view={}),                           
+        "plugins": dict(base_react={}),                                                               
```
