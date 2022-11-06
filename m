From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xplico
Date: Sun, 06 Nov 2022 18:02:01 +0000
Message-ID: <199876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199876
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Links with: #81418

**Project description**
_Xplico extracts information from captured packet data_

**Metadata**

* homepage URL: https://www.xplico.org/about
* source URL: https://github.com/xplico/xplico/
* license: unknown
* platforms: unix

I've packaged Xplico in our overlay

It needs some hammering to be _nixpkgs_ level quality and I have no time right now to deal with this bureaucracy, but it builds.

It works as far as I tested, it's not extensively tested, and the packaging may not cover the way _Xplico_ works (if it tries to change one of that cfg files then crashes will probably happen).

Our code based on latest commit: https://github.com/nixosbrasil/nixpkgs-brasil/blob/master/pacotes/forense/xplico/default.nix
That code builds, but it's not extensively tested.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199876
