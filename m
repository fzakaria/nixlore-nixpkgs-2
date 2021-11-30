From: =?utf-8?q?Roman_Fro=C5=82ow?= <rofrol@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] invokation -> invocation
Date: Tue, 30 Nov 2021 13:05:24 +0000
Message-ID: <148011.patch.1e3b1e19aa49@nixpkgs.nixlore.dev>
In-Reply-To: <148011@nixpkgs.nixlore.dev>
References: <148011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148011/commits/1e3b1e19aa49d47cc663db1b07312dd1fbe6fef8
X-GitHub-Login: rofrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/acme.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/acme.xml b/nixos/modules/security/acme.xml
index 8249da948c6d..bf93800a0af4 100644
--- a/nixos/modules/security/acme.xml
+++ b/nixos/modules/security/acme.xml
@@ -253,7 +253,7 @@ chmod 400 /var/lib/secrets/certs.secret
 </programlisting>
 
   <para>
-   Now you're all set to generate certs! You should monitor the first invokation
+   Now you're all set to generate certs! You should monitor the first invocation
    by running <literal>systemctl start acme-example.com.service &amp;
    journalctl -fu acme-example.com.service</literal> and watching its log output.
   </para>
