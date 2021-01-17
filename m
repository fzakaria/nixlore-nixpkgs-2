From: "tchanny" <tchanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go 1.15.6 problem with crypto/x509 and net/http
Date: Sun, 17 Jan 2021 18:37:13 +0000
Message-ID: <109660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109660
X-GitHub-Login: tchanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Hello! I've got a problem with net/http on Golang.
When I run the scripts I get an error in the terminal:
# crypto/x509
In file included from /usr/local/go/src/crypto/x509/root_cgo_darwin_amd64. go: 21:
In file included from /Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/Security.h:28:
/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecCertificate.h:51:10: fatal error: the file 'Security/x509defs. h' not found
#include <Security/x509defs. h>
^~~~~~~~~~~~~~~~~~~~~
/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecCertificate.h:51:10 note: to find x509defs header '.h' under 'security' (loaded from '/library/developer/CommandLineTools/SDKs/MacOSX.SDK/system/libraries/frameworks')
1 error is generated.
What is the problem?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109660
