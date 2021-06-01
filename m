From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] changelog: fix typo
Date: Tue, 01 Jun 2021 13:46:15 +0000
Message-ID: <125225.patch.8217ea500007@nixpkgs.nixlore.dev>
In-Reply-To: <125225@nixpkgs.nixlore.dev>
References: <125225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125225/commits/8217ea50000728c55fe8b21454ca2572743d8302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2105.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2105.xml b/nixos/doc/manual/release-notes/rl-2105.xml
index d76d7446e6b2..b0e4f923f066 100644
--- a/nixos/doc/manual/release-notes/rl-2105.xml
+++ b/nixos/doc/manual/release-notes/rl-2105.xml
@@ -795,7 +795,7 @@ environment.systemPackages = [
    <listitem>
     <para>
      In the <option>security.acme</option> module, use of <literal>--reuse-key</literal>
-     parameter  for Lego has been removed. It was introduced for HKPK, but this security
+     parameter for Lego has been removed. It was introduced for HKPK, but this security
      feature is now deprecated. It is a better security practice to rotate key pairs
      instead of always keeping the same. If you need to keep this parameter, you can add
      it back using <literal>extraLegoRenewFlags</literal> as an option for the
