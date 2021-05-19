From: "jleeuwes" <jleeuwes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/openssh: clarify authorizedKeys warning for NixOps
Date: Wed, 19 May 2021 07:49:19 +0000
Message-ID: <123642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123642
X-GitHub-Login: jleeuwes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_This is a documentation-only change._

###### Motivation for this change

The warning about authorizedKeys in combination with NixOps is a bit too alarming. I'm using NixOps and provision my own keys, for which using authorizedKeys is just fine. Also, for non-root users there's also no problem.

###### Things done

Built the manual and visually checked that the change looked okay.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123642
base-commit: 1341338ad41ce916ceb1547f883d5fcf74ca4688
