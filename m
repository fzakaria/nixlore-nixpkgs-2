From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-secrets: 3.8.3 -> 4.2.2
Date: Fri, 17 Feb 2023 07:04:04 +0000
Message-ID: <216752.c1434185838@nixpkgs.nixlore.dev>
In-Reply-To: <216752@nixpkgs.nixlore.dev>
References: <216752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216752#issuecomment-1434185838
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `hooks:` in `plugin.yaml` was remove in https://github.com/jkroepke/helm-secrets/commit/debdc015094734597b626d2ad8cbee273d989e1e since v3.6.0, no need to remove them now.
