From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca
Date: Sun, 24 Jan 2021 21:56:45 +0000
Message-ID: <97225.c766439111@nixpkgs.nixlore.dev>
In-Reply-To: <97225@nixpkgs.nixlore.dev>
References: <97225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97225#issuecomment-766439111
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Church- don't you also need to add:
```diff
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1ccfba68453..ff8798c133e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -836,6 +836,7 @@
   ./services/security/shibboleth-sp.nix
   ./services/security/sks.nix
   ./services/security/sshguard.nix
+  ./services/security/step-ca.nix
   ./services/security/tor.nix
   ./services/security/torify.nix
   ./services/security/torsocks.nix
```
(Also adressing the feedback would probably be nice).
If you find the time it would be great if you could add options for predefined CA keys. (See https://smallstep.com/docs/step-cli/reference/ca/init)
