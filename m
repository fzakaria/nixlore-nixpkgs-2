From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: add extraConfigBeforePlugins
Date: Wed, 22 Mar 2023 11:19:56 +0000
Message-ID: <222515.c1479381799@nixpkgs.nixlore.dev>
In-Reply-To: <222515@nixpkgs.nixlore.dev>
References: <222515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222515#issuecomment-1479381799
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: with this change it still isn't possible to make the `sysstat` and `power-theme` plugins play nicely together. The `power-theme` plugin blows away the `status-right` setting when it is sourced.

Maybe we need `extraConfigBeforePlugins` and `extraConfigAfterPlugins`?
