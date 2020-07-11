From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: Fix dependency restriction
Date: Sat, 11 Jul 2020 19:20:55 +0000
Message-ID: <92955.patch.df8552e534c6@nixpkgs.nixlore.dev>
In-Reply-To: <92955@nixpkgs.nixlore.dev>
References: <92955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92955/commits/df8552e534c6c89074f21c89a79eac709ac701bf
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/0001-setup.py-relax-dependencies.patch      | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/0001-setup.py-relax-dependencies.patch b/pkgs/servers/home-assistant/0001-setup.py-relax-dependencies.patch
index e5718e084a79..7009a0361375 100644
--- a/pkgs/servers/home-assistant/0001-setup.py-relax-dependencies.patch
+++ b/pkgs/servers/home-assistant/0001-setup.py-relax-dependencies.patch
@@ -20,5 +20,6 @@ index 4e46f63217..b1aafee59d 100755
 +    "requests>=2.23.0",
 +    "ruamel.yaml>=0.15.100",
      "voluptuous==0.11.7",
-     "voluptuous-serialize==2.3.0",
+-    "voluptuous-serialize==2.3.0",
++    "voluptuous-serialize>=2.3.0",
  ]
