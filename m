From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nixos/spamassassin: add DMARC module to default config
Date: Sun, 21 May 2023 18:56:14 +0000
Message-ID: <233282.patch.58b48cd7209f@nixpkgs.nixlore.dev>
In-Reply-To: <233282@nixpkgs.nixlore.dev>
References: <233282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233282/commits/58b48cd7209fc181847ee850b090c4f5c3b74165
X-GitHub-Login: pkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/spamassassin.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/mail/spamassassin.nix b/nixos/modules/services/mail/spamassassin.nix
index 4b5736dfd1bc..072172e31451 100644
--- a/nixos/modules/services/mail/spamassassin.nix
+++ b/nixos/modules/services/mail/spamassassin.nix
@@ -77,6 +77,7 @@ in
           loadplugin Mail::SpamAssassin::Plugin::Check
           #loadplugin Mail::SpamAssassin::Plugin::DCC
           loadplugin Mail::SpamAssassin::Plugin::DKIM
+          loadplugin Mail::SpamAssassin::Plugin::DMARC
           loadplugin Mail::SpamAssassin::Plugin::DNSEval
           loadplugin Mail::SpamAssassin::Plugin::FreeMail
           loadplugin Mail::SpamAssassin::Plugin::HeaderEval
