From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyinstrument: 5.1.3 -> 5.1.4
Date: Sun, 13 Dec 2026 16:00:55 +0000
Message-ID: <594728.c7675518994@nixpkgs.nixlore.dev>
In-Reply-To: <594728@nixpkgs.nixlore.dev>
References: <594728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594728#issuecomment-7675518994
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594728 --tests`
Commit: `59e6ec578499d6592e94c1d064e04ea505ca5b5d`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- netbox.tests.satisfiesBaseRequirements (netbox_4_7.tests.satisfiesBaseRequirements)

  ✅ 2 tests built:

- glances.tests.service
- netbox.tests.netbox (netbox_4_7.tests.netbox)

  ✅ 39 packages built:

- glances
- netbox (netbox_4_7)
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-diode
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-floorplan-plugin
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-peering-manager
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-documents
- python313Packages.pyinstrument
- python313Packages.strawberry-graphql
- python313Packages.strawberry-graphql-django
- netboxPlugins.netbox-attachments
- python314Packages.pyinstrument
- python314Packages.coffea
- python314Packages.strawberry-graphql-django
- python314Packages.strawberry-graphql
- python313Packages.coffea

---

netbox.tests.satisfiesBaseRequirements
<pre>  - django-mptt==0.18.0 not satisfied by version 0.21.1
  - django-prometheus!=2.4.1,&lt;2.5.0,&gt;=2.4.0 not satisfied by version 2.5.0</pre>
