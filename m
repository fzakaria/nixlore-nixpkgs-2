From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CoreDNS: Allow to build with custom plugins
Date: Fri, 19 Nov 2021 10:09:45 +0000
Message-ID: <146603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146603
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
CoreDNS is all about plugins. By default it builds with a list of default plugins: https://coredns.io/plugins/

But you can also include your own plugins. CoreDNS team maintains a list of optional plugins, some of them maintained by the CoreDNS team directly: https://coredns.io/explugins/

I think we should provide a way to build coredns with extra plugins. The part that looks tricky to me, is how to combine the source code for those extra plugins with `buildGoModule`

### Notify maintainers

@rushmorem @rtreffer @deltaevo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146603
