From: "jamal" <jamal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Configure Docker proxy without configuring proxy for entire system
Date: Thu, 12 Nov 2020 06:09:53 +0000
Message-ID: <103559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103559
X-GitHub-Login: jamal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
There are situations where you may want to set proxy env vars for Docker without configuring a proxy for the entire system. For example, for some corporate VPNs / proxies where you are split tunneling traffic and only want Docker and similar tools to use the proxy.

**To Reproduce**
Steps to reproduce the behavior:
1. Enable Docker using `virtualisation.docker.enable = true`
2. Try to `docker pull` from a registry that is behind a proxy

**Expected behavior**
In addition to being able to set networking.proxy on the system to define the proxy for Docker, it would be good to be able to override the proxy for just Docker.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103559
