From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/oauth2_proxy_nginx: add nginx config only if oauth2_proxy is enabled
Date: Mon, 15 Mar 2021 17:13:36 +0000
Message-ID: <116444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116444
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because sometimes it is more convenient and explicit to disable `oauth2_proxy` that commenting out `config.services.oauth2_proxy.nginx.virtualHosts`, and also because if we explicitly disable `oauth2_proxy` then we don't want the nginx config either.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116444
base-commit: 22beae03e67e414cee23b135dd5ce9e0446dbc9c
