From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Collabora Online Development Edition & Nextcloud support
Date: Tue, 28 Feb 2023 20:37:03 +0000
Message-ID: <218878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218878
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Collaborative online document editing software. In particular, it should be possible to integrate this into a Nextcloud server. (CC Nextcloud maintainers @schneefux @bachp @globin @ma27)

See an example where someone integrated this with Nextcloud, but Collabora in a docker container:
https://discourse.nixos.org/t/does-someone-run-nextcloud-onlyoffice/25382/2?u=turion

Ideally one could do `services.nextcloud.code.enable = true;` and there would be collabora support.

**Metadata**

* homepage URL: https://www.collaboraoffice.com/code/
* source URL: https://github.com/CollaboraOnline/online
* license: "primarily under the [MPLv2](http://mozilla.org/MPL/2.0/) license. Some parts are under other open source licences, see e.g. [browser/LICENSE](https://github.com/CollaboraOnline/online/blob/master/browser/LICENSE)." (quoted from https://github.com/CollaboraOnline/online#key-features)
* platforms: I guess linux only (the server bit)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218878
