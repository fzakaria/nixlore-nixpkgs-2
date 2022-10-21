From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mocket: disable test_gethostbyname
Date: Fri, 21 Oct 2022 18:14:48 +0000
Message-ID: <197078.c1287290300@nixpkgs.nixlore.dev>
In-Reply-To: <197078@nixpkgs.nixlore.dev>
References: <197078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197078#issuecomment-1287290300
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 197078` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  46 packages marked as broken and skipped:

- baserow
- buildbot
- buildbot-full
- buildbot-ui
- dyndnsc
- etesync-dav
- grab-site
- magic-wormhole
- mailman
- mailman-hyperkitty
- mitmproxy
- mitmproxy2swagger
- odoo
- paperless-ngx
- privacyidea
- python310Packages.buildbot
- python310Packages.buildbot-full
- python310Packages.buildbot-ui
- python310Packages.channels
- python310Packages.channels-redis
- python310Packages.daphne
- python310Packages.json-logging
- python310Packages.ldaptor
- python310Packages.magic-wormhole
- python310Packages.magic-wormhole-mailbox-server
- python310Packages.mitmproxy
- python310Packages.privacyidea-ldap-proxy
- python310Packages.pytest-ansible
- python310Packages.strawberry-graphql
- python39Packages.buildbot
- python39Packages.buildbot-full
- python39Packages.buildbot-ui
- python39Packages.channels
- python39Packages.channels-redis
- python39Packages.daphne
- python39Packages.json-logging
- python39Packages.ldaptor
- python39Packages.magic-wormhole
- python39Packages.magic-wormhole-mailbox-server
- python39Packages.mitmproxy
- python39Packages.privacyidea-ldap-proxy
- python39Packages.pytest-ansible
- python39Packages.strawberry-graphql
- wapiti
- zeroc-ice
- zeroc-ice-cpp11

  40 packages failed to build:

- buildbot-worker (python310Packages.buildbot-worker)
- datadog-agent
- datadog-process-agent
- napalm
- pypiserver (python310Packages.pypiserver)
- python310Packages.aiofile
- python310Packages.aiomisc
- python310Packages.amqtt
- python310Packages.bimmer-connected
- python310Packages.caio
- python310Packages.magic-wormhole-transit-relay
- python310Packages.napalm
- python310Packages.napalm-hp-procurve
- python310Packages.radicale_infcloud
- python310Packages.roombapy
- python310Packages.volvooncall
- python39Packages.aiofile
- python39Packages.aiomisc
- python39Packages.amqtt
- python39Packages.bimmer-connected
- python39Packages.buildbot-worker
- python39Packages.caio
- python39Packages.magic-wormhole-transit-relay
- python39Packages.napalm
- python39Packages.napalm-hp-procurve
- python39Packages.pypiserver
- python39Packages.radicale_infcloud
- python39Packages.roombapy
- python39Packages.volvooncall
- radicale (radicale3)
- sourcehut.buildsrht
- sourcehut.dispatchsrht
- sourcehut.gitsrht
- sourcehut.hgsrht
- sourcehut.hubsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sourcehut.metasrht
- sourcehut.pastesrht
- sourcehut.todosrht

  72 packages built:

- ansible (ansible_2_12)
- ansible-later (python310Packages.ansible-later)
- ansible-lint (python310Packages.ansible-lint)
- ansible_2_13 (python310Packages.ansible-core)
- apache-airflow (python310Packages.apache-airflow)
- devpi-client
- devpi-server
- etebase-server (python310Packages.etebase-server)
- gam
- octoprint
- parsedmarc (python310Packages.parsedmarc)
- pgadmin4
- python310Packages.ansible
- python310Packages.ansible-compat
- python310Packages.ansible-kernel
- python310Packages.ansible-runner
- python310Packages.autobahn
- python310Packages.ciscoconfparse
- python310Packages.dependency-injector
- python310Packages.fastapi
- python310Packages.fastapi-mail
- python310Packages.flask-admin
- python310Packages.flask-appbuilder
- python310Packages.flask-security-too
- python310Packages.geoip2
- python310Packages.ihatemoney
- python310Packages.mocket
- python310Packages.ormar
- python310Packages.passlib
- python310Packages.pg8000
- python310Packages.slowapi
- python310Packages.sopel
- python310Packages.sqlalchemy-continuum
- python310Packages.sqlalchemy-i18n
- python310Packages.sqlalchemy-utils
- trytond (python310Packages.trytond)
- ttp (python310Packages.ttp)
- python39Packages.ansible
- python39Packages.ansible-compat
- python39Packages.ansible-core
- python39Packages.ansible-kernel
- python39Packages.ansible-later
- python39Packages.ansible-lint
- python39Packages.ansible-runner
- python39Packages.apache-airflow
- python39Packages.autobahn
- python39Packages.ciscoconfparse
- python39Packages.dependency-injector
- python39Packages.etebase-server
- python39Packages.fastapi
- python39Packages.fastapi-mail
- python39Packages.flask-admin
- python39Packages.flask-appbuilder
- python39Packages.flask-security-too
- python39Packages.geoip2
- python39Packages.ihatemoney
- python39Packages.mocket
- python39Packages.ormar
- python39Packages.parsedmarc
- python39Packages.passlib
- python39Packages.pg8000
- python39Packages.slowapi
- python39Packages.sopel
- python39Packages.sqlalchemy-continuum
- python39Packages.sqlalchemy-i18n
- python39Packages.sqlalchemy-utils
- python39Packages.trytond
- python39Packages.ttp
- radicale2
- soco-cli
- sourcehut.coresrht
- theharvester
