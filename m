From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glances: 3.2.3.1 -> 3.2.4.2
Date: Tue, 23 Nov 2021 04:24:45 +0000
Message-ID: <147038.c976158799@nixpkgs.nixlore.dev>
In-Reply-To: <147038@nixpkgs.nixlore.dev>
References: <147038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147038#issuecomment-976158799
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to build on darwin with sandox enabled.

Result of `nixpkgs-review pr 147038` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- glances

Full log
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/gn8jghkwpw3p7c6qdq1r0lfq7cq9qpyd-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/unitest.py
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/glances
copying glances/amps_list.py -> build/lib/glances
copying glances/stats_client.py -> build/lib/glances
copying glances/client_browser.py -> build/lib/glances
copying glances/standalone.py -> build/lib/glances
copying glances/server.py -> build/lib/glances
copying glances/web_list.py -> build/lib/glances
copying glances/attribute.py -> build/lib/glances
copying glances/config.py -> build/lib/glances
copying glances/compat.py -> build/lib/glances
copying glances/thresholds.py -> build/lib/glances
copying glances/webserver.py -> build/lib/glances
copying glances/autodiscover.py -> build/lib/glances
copying glances/stats_server.py -> build/lib/glances
copying glances/stats_client_snmp.py -> build/lib/glances
copying glances/events.py -> build/lib/glances
copying glances/timer.py -> build/lib/glances
copying glances/static_list.py -> build/lib/glances
copying glances/globals.py -> build/lib/glances
copying glances/client.py -> build/lib/glances
copying glances/secure.py -> build/lib/glances
copying glances/actions.py -> build/lib/glances
copying glances/__init__.py -> build/lib/glances
copying glances/logger.py -> build/lib/glances
copying glances/processes.py -> build/lib/glances
copying glances/password_list.py -> build/lib/glances
copying glances/stats.py -> build/lib/glances
copying glances/snmp.py -> build/lib/glances
copying glances/cpu_percent.py -> build/lib/glances
copying glances/filter.py -> build/lib/glances
copying glances/outdated.py -> build/lib/glances
copying glances/password.py -> build/lib/glances
copying glances/main.py -> build/lib/glances
copying glances/folder_list.py -> build/lib/glances
copying glances/__main__.py -> build/lib/glances
copying glances/ports_list.py -> build/lib/glances
copying glances/history.py -> build/lib/glances
running egg_info
creating Glances.egg-info
writing Glances.egg-info/PKG-INFO
writing dependency_links to Glances.egg-info/dependency_links.txt
writing entry points to Glances.egg-info/entry_points.txt
writing requirements to Glances.egg-info/requires.txt
writing top-level names to Glances.egg-info/top_level.txt
writing manifest file 'Glances.egg-info/SOURCES.txt'
reading manifest file 'Glances.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'COPYING'
adding license file 'AUTHORS'
writing manifest file 'Glances.egg-info/SOURCES.txt'
creating build/lib/glances/amps
copying glances/amps/__init__.py -> build/lib/glances/amps
copying glances/amps/glances_amp.py -> build/lib/glances/amps
copying glances/amps/glances_default.py -> build/lib/glances/amps
copying glances/amps/glances_nginx.py -> build/lib/glances/amps
copying glances/amps/glances_systemd.py -> build/lib/glances/amps
copying glances/amps/glances_systemv.py -> build/lib/glances/amps
creating build/lib/glances/exports
copying glances/exports/__init__.py -> build/lib/glances/exports
copying glances/exports/glances_cassandra.py -> build/lib/glances/exports
copying glances/exports/glances_couchdb.py -> build/lib/glances/exports
copying glances/exports/glances_csv.py -> build/lib/glances/exports
copying glances/exports/glances_elasticsearch.py -> build/lib/glances/exports
copying glances/exports/glances_export.py -> build/lib/glances/exports
copying glances/exports/glances_graph.py -> build/lib/glances/exports
copying glances/exports/glances_graphite.py -> build/lib/glances/exports
copying glances/exports/glances_influxdb.py -> build/lib/glances/exports
copying glances/exports/glances_influxdb2.py -> build/lib/glances/exports
copying glances/exports/glances_json.py -> build/lib/glances/exports
copying glances/exports/glances_kafka.py -> build/lib/glances/exports
copying glances/exports/glances_mqtt.py -> build/lib/glances/exports
copying glances/exports/glances_opentsdb.py -> build/lib/glances/exports
copying glances/exports/glances_prometheus.py -> build/lib/glances/exports
copying glances/exports/glances_rabbitmq.py -> build/lib/glances/exports
copying glances/exports/glances_restful.py -> build/lib/glances/exports
copying glances/exports/glances_riemann.py -> build/lib/glances/exports
copying glances/exports/glances_statsd.py -> build/lib/glances/exports
copying glances/exports/glances_zeromq.py -> build/lib/glances/exports
creating build/lib/glances/outputs
copying glances/outputs/__init__.py -> build/lib/glances/outputs
copying glances/outputs/glances_bars.py -> build/lib/glances/outputs
copying glances/outputs/glances_bottle.py -> build/lib/glances/outputs
copying glances/outputs/glances_curses.py -> build/lib/glances/outputs
copying glances/outputs/glances_curses_browser.py -> build/lib/glances/outputs
copying glances/outputs/glances_sparklines.py -> build/lib/glances/outputs
copying glances/outputs/glances_stdout.py -> build/lib/glances/outputs
copying glances/outputs/glances_stdout_apidoc.py -> build/lib/glances/outputs
copying glances/outputs/glances_stdout_csv.py -> build/lib/glances/outputs
copying glances/outputs/glances_stdout_issue.py -> build/lib/glances/outputs
creating build/lib/glances/outputs/static
copying glances/outputs/static/.gitignore -> build/lib/glances/outputs/static
copying glances/outputs/static/README.md -> build/lib/glances/outputs/static
copying glances/outputs/static/package-lock.json -> build/lib/glances/outputs/static
copying glances/outputs/static/package.json -> build/lib/glances/outputs/static
copying glances/outputs/static/webpack.config.js -> build/lib/glances/outputs/static
creating build/lib/glances/outputs/static/css
copying glances/outputs/static/css/bootstrap.less -> build/lib/glances/outputs/static/css
copying glances/outputs/static/css/style.scss -> build/lib/glances/outputs/static/css
copying glances/outputs/static/css/variables.less -> build/lib/glances/outputs/static/css
creating build/lib/glances/outputs/static/images
copying glances/outputs/static/images/favicon.ico -> build/lib/glances/outputs/static/images
copying glances/outputs/static/images/glances.png -> build/lib/glances/outputs/static/images
creating build/lib/glances/outputs/static/js
copying glances/outputs/static/js/app.js -> build/lib/glances/outputs/static/js
copying glances/outputs/static/js/directives.js -> build/lib/glances/outputs/static/js
copying glances/outputs/static/js/filters.js -> build/lib/glances/outputs/static/js
copying glances/outputs/static/js/module.js -> build/lib/glances/outputs/static/js
creating build/lib/glances/outputs/static/js/components
copying glances/outputs/static/js/components/index.js -> build/lib/glances/outputs/static/js/components
creating build/lib/glances/outputs/static/js/components/glances
copying glances/outputs/static/js/components/glances/component.js -> build/lib/glances/outputs/static/js/components/glances
copying glances/outputs/static/js/components/glances/controller.js -> build/lib/glances/outputs/static/js/components/glances
copying glances/outputs/static/js/components/glances/view.html -> build/lib/glances/outputs/static/js/components/glances
creating build/lib/glances/outputs/static/js/components/help
copying glances/outputs/static/js/components/help/component.js -> build/lib/glances/outputs/static/js/components/help
copying glances/outputs/static/js/components/help/controller.js -> build/lib/glances/outputs/static/js/components/help
copying glances/outputs/static/js/components/help/view.html -> build/lib/glances/outputs/static/js/components/help
creating build/lib/glances/outputs/static/js/components/plugin-alert
copying glances/outputs/static/js/components/plugin-alert/component.js -> build/lib/glances/outputs/static/js/components/plugin-alert
copying glances/outputs/static/js/components/plugin-alert/controller.js -> build/lib/glances/outputs/static/js/components/plugin-alert
copying glances/outputs/static/js/components/plugin-alert/view.html -> build/lib/glances/outputs/static/js/components/plugin-alert
creating build/lib/glances/outputs/static/js/components/plugin-amps
copying glances/outputs/static/js/components/plugin-amps/component.js -> build/lib/glances/outputs/static/js/components/plugin-amps
copying glances/outputs/static/js/components/plugin-amps/controller.js -> build/lib/glances/outputs/static/js/components/plugin-amps
copying glances/outputs/static/js/components/plugin-amps/view.html -> build/lib/glances/outputs/static/js/components/plugin-amps
creating build/lib/glances/outputs/static/js/components/plugin-cloud
copying glances/outputs/static/js/components/plugin-cloud/component.js -> build/lib/glances/outputs/static/js/components/plugin-cloud
copying glances/outputs/static/js/components/plugin-cloud/controller.js -> build/lib/glances/outputs/static/js/components/plugin-cloud
copying glances/outputs/static/js/components/plugin-cloud/view.html -> build/lib/glances/outputs/static/js/components/plugin-cloud
creating build/lib/glances/outputs/static/js/components/plugin-connections
copying glances/outputs/static/js/components/plugin-connections/component.js -> build/lib/glances/outputs/static/js/components/plugin-connections
copying glances/outputs/static/js/components/plugin-connections/controller.js -> build/lib/glances/outputs/static/js/components/plugin-connections
copying glances/outputs/static/js/components/plugin-connections/view.html -> build/lib/glances/outputs/static/js/components/plugin-connections
creating build/lib/glances/outputs/static/js/components/plugin-cpu
copying glances/outputs/static/js/components/plugin-cpu/component.js -> build/lib/glances/outputs/static/js/components/plugin-cpu
copying glances/outputs/static/js/components/plugin-cpu/controller.js -> build/lib/glances/outputs/static/js/components/plugin-cpu
copying glances/outputs/static/js/components/plugin-cpu/view.html -> build/lib/glances/outputs/static/js/components/plugin-cpu
creating build/lib/glances/outputs/static/js/components/plugin-diskio
copying glances/outputs/static/js/components/plugin-diskio/component.js -> build/lib/glances/outputs/static/js/components/plugin-diskio
copying glances/outputs/static/js/components/plugin-diskio/controller.js -> build/lib/glances/outputs/static/js/components/plugin-diskio
copying glances/outputs/static/js/components/plugin-diskio/view.html -> build/lib/glances/outputs/static/js/components/plugin-diskio
creating build/lib/glances/outputs/static/js/components/plugin-docker
copying glances/outputs/static/js/components/plugin-docker/component.js -> build/lib/glances/outputs/static/js/components/plugin-docker
copying glances/outputs/static/js/components/plugin-docker/controller.js -> build/lib/glances/outputs/static/js/components/plugin-docker
copying glances/outputs/static/js/components/plugin-docker/view.html -> build/lib/glances/outputs/static/js/components/plugin-docker
creating build/lib/glances/outputs/static/js/components/plugin-folders
copying glances/outputs/static/js/components/plugin-folders/component.js -> build/lib/glances/outputs/static/js/components/plugin-folders
copying glances/outputs/static/js/components/plugin-folders/controller.js -> build/lib/glances/outputs/static/js/components/plugin-folders
copying glances/outputs/static/js/components/plugin-folders/view.html -> build/lib/glances/outputs/static/js/components/plugin-folders
creating build/lib/glances/outputs/static/js/components/plugin-fs
copying glances/outputs/static/js/components/plugin-fs/component.js -> build/lib/glances/outputs/static/js/components/plugin-fs
copying glances/outputs/static/js/components/plugin-fs/controller.js -> build/lib/glances/outputs/static/js/components/plugin-fs
copying glances/outputs/static/js/components/plugin-fs/view.html -> build/lib/glances/outputs/static/js/components/plugin-fs
creating build/lib/glances/outputs/static/js/components/plugin-gpu
copying glances/outputs/static/js/components/plugin-gpu/component.js -> build/lib/glances/outputs/static/js/components/plugin-gpu
copying glances/outputs/static/js/components/plugin-gpu/controller.js -> build/lib/glances/outputs/static/js/components/plugin-gpu
copying glances/outputs/static/js/components/plugin-gpu/view.html -> build/lib/glances/outputs/static/js/components/plugin-gpu
creating build/lib/glances/outputs/static/js/components/plugin-ip
copying glances/outputs/static/js/components/plugin-ip/component.js -> build/lib/glances/outputs/static/js/components/plugin-ip
copying glances/outputs/static/js/components/plugin-ip/controller.js -> build/lib/glances/outputs/static/js/components/plugin-ip
copying glances/outputs/static/js/components/plugin-ip/view.html -> build/lib/glances/outputs/static/js/components/plugin-ip
creating build/lib/glances/outputs/static/js/components/plugin-irq
copying glances/outputs/static/js/components/plugin-irq/component.js -> build/lib/glances/outputs/static/js/components/plugin-irq
copying glances/outputs/static/js/components/plugin-irq/controller.js -> build/lib/glances/outputs/static/js/components/plugin-irq
copying glances/outputs/static/js/components/plugin-irq/view.html -> build/lib/glances/outputs/static/js/components/plugin-irq
creating build/lib/glances/outputs/static/js/components/plugin-load
copying glances/outputs/static/js/components/plugin-load/component.js -> build/lib/glances/outputs/static/js/components/plugin-load
copying glances/outputs/static/js/components/plugin-load/controller.js -> build/lib/glances/outputs/static/js/components/plugin-load
copying glances/outputs/static/js/components/plugin-load/view.html -> build/lib/glances/outputs/static/js/components/plugin-load
creating build/lib/glances/outputs/static/js/components/plugin-mem
copying glances/outputs/static/js/components/plugin-mem/component.js -> build/lib/glances/outputs/static/js/components/plugin-mem
copying glances/outputs/static/js/components/plugin-mem/controller.js -> build/lib/glances/outputs/static/js/components/plugin-mem
copying glances/outputs/static/js/components/plugin-mem/view.html -> build/lib/glances/outputs/static/js/components/plugin-mem
creating build/lib/glances/outputs/static/js/components/plugin-mem-more
copying glances/outputs/static/js/components/plugin-mem-more/component.js -> build/lib/glances/outputs/static/js/components/plugin-mem-more
copying glances/outputs/static/js/components/plugin-mem-more/controller.js -> build/lib/glances/outputs/static/js/components/plugin-mem-more
copying glances/outputs/static/js/components/plugin-mem-more/view.html -> build/lib/glances/outputs/static/js/components/plugin-mem-more
creating build/lib/glances/outputs/static/js/components/plugin-memswap
copying glances/outputs/static/js/components/plugin-memswap/component.js -> build/lib/glances/outputs/static/js/components/plugin-memswap
copying glances/outputs/static/js/components/plugin-memswap/controller.js -> build/lib/glances/outputs/static/js/components/plugin-memswap
copying glances/outputs/static/js/components/plugin-memswap/view.html -> build/lib/glances/outputs/static/js/components/plugin-memswap
creating build/lib/glances/outputs/static/js/components/plugin-network
copying glances/outputs/static/js/components/plugin-network/component.js -> build/lib/glances/outputs/static/js/components/plugin-network
copying glances/outputs/static/js/components/plugin-network/controller.js -> build/lib/glances/outputs/static/js/components/plugin-network
copying glances/outputs/static/js/components/plugin-network/view.html -> build/lib/glances/outputs/static/js/components/plugin-network
creating build/lib/glances/outputs/static/js/components/plugin-percpu
copying glances/outputs/static/js/components/plugin-percpu/component.js -> build/lib/glances/outputs/static/js/components/plugin-percpu
copying glances/outputs/static/js/components/plugin-percpu/controller.js -> build/lib/glances/outputs/static/js/components/plugin-percpu
copying glances/outputs/static/js/components/plugin-percpu/view.html -> build/lib/glances/outputs/static/js/components/plugin-percpu
creating build/lib/glances/outputs/static/js/components/plugin-ports
copying glances/outputs/static/js/components/plugin-ports/component.js -> build/lib/glances/outputs/static/js/components/plugin-ports
copying glances/outputs/static/js/components/plugin-ports/controller.js -> build/lib/glances/outputs/static/js/components/plugin-ports
copying glances/outputs/static/js/components/plugin-ports/view.html -> build/lib/glances/outputs/static/js/components/plugin-ports
creating build/lib/glances/outputs/static/js/components/plugin-process
copying glances/outputs/static/js/components/plugin-process/component.js -> build/lib/glances/outputs/static/js/components/plugin-process
copying glances/outputs/static/js/components/plugin-process/controller.js -> build/lib/glances/outputs/static/js/components/plugin-process
copying glances/outputs/static/js/components/plugin-process/view.html -> build/lib/glances/outputs/static/js/components/plugin-process
creating build/lib/glances/outputs/static/js/components/plugin-processcount
copying glances/outputs/static/js/components/plugin-processcount/component.js -> build/lib/glances/outputs/static/js/components/plugin-processcount
copying glances/outputs/static/js/components/plugin-processcount/controller.js -> build/lib/glances/outputs/static/js/components/plugin-processcount
copying glances/outputs/static/js/components/plugin-processcount/view.html -> build/lib/glances/outputs/static/js/components/plugin-processcount
creating build/lib/glances/outputs/static/js/components/plugin-processlist
copying glances/outputs/static/js/components/plugin-processlist/component.js -> build/lib/glances/outputs/static/js/components/plugin-processlist
copying glances/outputs/static/js/components/plugin-processlist/controller.js -> build/lib/glances/outputs/static/js/components/plugin-processlist
copying glances/outputs/static/js/components/plugin-processlist/view.html -> build/lib/glances/outputs/static/js/components/plugin-processlist
creating build/lib/glances/outputs/static/js/components/plugin-quicklook
copying glances/outputs/static/js/components/plugin-quicklook/component.js -> build/lib/glances/outputs/static/js/components/plugin-quicklook
copying glances/outputs/static/js/components/plugin-quicklook/controller.js -> build/lib/glances/outputs/static/js/components/plugin-quicklook
copying glances/outputs/static/js/components/plugin-quicklook/view.html -> build/lib/glances/outputs/static/js/components/plugin-quicklook
creating build/lib/glances/outputs/static/js/components/plugin-raid
copying glances/outputs/static/js/components/plugin-raid/component.js -> build/lib/glances/outputs/static/js/components/plugin-raid
copying glances/outputs/static/js/components/plugin-raid/controller.js -> build/lib/glances/outputs/static/js/components/plugin-raid
copying glances/outputs/static/js/components/plugin-raid/view.html -> build/lib/glances/outputs/static/js/components/plugin-raid
creating build/lib/glances/outputs/static/js/components/plugin-sensors
copying glances/outputs/static/js/components/plugin-sensors/component.js -> build/lib/glances/outputs/static/js/components/plugin-sensors
copying glances/outputs/static/js/components/plugin-sensors/controller.js -> build/lib/glances/outputs/static/js/components/plugin-sensors
copying glances/outputs/static/js/components/plugin-sensors/view.html -> build/lib/glances/outputs/static/js/components/plugin-sensors
creating build/lib/glances/outputs/static/js/components/plugin-system
copying glances/outputs/static/js/components/plugin-system/component.js -> build/lib/glances/outputs/static/js/components/plugin-system
copying glances/outputs/static/js/components/plugin-system/controller.js -> build/lib/glances/outputs/static/js/components/plugin-system
copying glances/outputs/static/js/components/plugin-system/view.html -> build/lib/glances/outputs/static/js/components/plugin-system
creating build/lib/glances/outputs/static/js/components/plugin-uptime
copying glances/outputs/static/js/components/plugin-uptime/component.js -> build/lib/glances/outputs/static/js/components/plugin-uptime
copying glances/outputs/static/js/components/plugin-uptime/controller.js -> build/lib/glances/outputs/static/js/components/plugin-uptime
copying glances/outputs/static/js/components/plugin-uptime/view.html -> build/lib/glances/outputs/static/js/components/plugin-uptime
creating build/lib/glances/outputs/static/js/components/plugin-wifi
copying glances/outputs/static/js/components/plugin-wifi/component.js -> build/lib/glances/outputs/static/js/components/plugin-wifi
copying glances/outputs/static/js/components/plugin-wifi/controller.js -> build/lib/glances/outputs/static/js/components/plugin-wifi
copying glances/outputs/static/js/components/plugin-wifi/view.html -> build/lib/glances/outputs/static/js/components/plugin-wifi
creating build/lib/glances/outputs/static/js/services
copying glances/outputs/static/js/services/favicon.js -> build/lib/glances/outputs/static/js/services
copying glances/outputs/static/js/services/index.js -> build/lib/glances/outputs/static/js/services
copying glances/outputs/static/js/services/plugin_helper.js -> build/lib/glances/outputs/static/js/services
copying glances/outputs/static/js/services/stats.js -> build/lib/glances/outputs/static/js/services
creating build/lib/glances/outputs/static/public
copying glances/outputs/static/public/87708faeed9a66b0fcdb.png -> build/lib/glances/outputs/static/public
copying glances/outputs/static/public/favicon.ico -> build/lib/glances/outputs/static/public
copying glances/outputs/static/public/glances.js -> build/lib/glances/outputs/static/public
copying glances/outputs/static/public/glances.map.js -> build/lib/glances/outputs/static/public
creating build/lib/glances/outputs/static/templates
copying glances/outputs/static/templates/index.html.tpl -> build/lib/glances/outputs/static/templates
creating build/lib/glances/plugins
copying glances/plugins/__init__.py -> build/lib/glances/plugins
copying glances/plugins/glances_alert.py -> build/lib/glances/plugins
copying glances/plugins/glances_amps.py -> build/lib/glances/plugins
copying glances/plugins/glances_cloud.py -> build/lib/glances/plugins
copying glances/plugins/glances_connections.py -> build/lib/glances/plugins
copying glances/plugins/glances_core.py -> build/lib/glances/plugins
copying glances/plugins/glances_cpu.py -> build/lib/glances/plugins
copying glances/plugins/glances_diskio.py -> build/lib/glances/plugins
copying glances/plugins/glances_docker.py -> build/lib/glances/plugins
copying glances/plugins/glances_folders.py -> build/lib/glances/plugins
copying glances/plugins/glances_fs.py -> build/lib/glances/plugins
copying glances/plugins/glances_gpu.py -> build/lib/glances/plugins
copying glances/plugins/glances_help.py -> build/lib/glances/plugins
copying glances/plugins/glances_ip.py -> build/lib/glances/plugins
copying glances/plugins/glances_irq.py -> build/lib/glances/plugins
copying glances/plugins/glances_load.py -> build/lib/glances/plugins
copying glances/plugins/glances_mem.py -> build/lib/glances/plugins
copying glances/plugins/glances_memswap.py -> build/lib/glances/plugins
copying glances/plugins/glances_network.py -> build/lib/glances/plugins
copying glances/plugins/glances_now.py -> build/lib/glances/plugins
copying glances/plugins/glances_percpu.py -> build/lib/glances/plugins
copying glances/plugins/glances_plugin.py -> build/lib/glances/plugins
copying glances/plugins/glances_ports.py -> build/lib/glances/plugins
copying glances/plugins/glances_processcount.py -> build/lib/glances/plugins
copying glances/plugins/glances_processlist.py -> build/lib/glances/plugins
copying glances/plugins/glances_psutilversion.py -> build/lib/glances/plugins
copying glances/plugins/glances_quicklook.py -> build/lib/glances/plugins
copying glances/plugins/glances_raid.py -> build/lib/glances/plugins
copying glances/plugins/glances_sensors.py -> build/lib/glances/plugins
copying glances/plugins/glances_smart.py -> build/lib/glances/plugins
copying glances/plugins/glances_system.py -> build/lib/glances/plugins
copying glances/plugins/glances_uptime.py -> build/lib/glances/plugins
copying glances/plugins/glances_wifi.py -> build/lib/glances/plugins
creating build/lib/glances/plugins/sensors
copying glances/plugins/sensors/__init__.py -> build/lib/glances/plugins/sensors
copying glances/plugins/sensors/glances_batpercent.py -> build/lib/glances/plugins/sensors
copying glances/plugins/sensors/glances_hddtemp.py -> build/lib/glances/plugins/sensors
installing to build/bdist.macosx-10.6-x86_64/wheel
running install
running install_lib
creating build/bdist.macosx-10.6-x86_64
creating build/bdist.macosx-10.6-x86_64/wheel
creating build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/amps_list.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/stats_client.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/client_browser.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
creating build/bdist.macosx-10.6-x86_64/wheel/glances/amps
copying build/lib/glances/amps/glances_systemd.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/amps
copying build/lib/glances/amps/glances_amp.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/amps
copying build/lib/glances/amps/glances_systemv.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/amps
copying build/lib/glances/amps/__init__.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/amps
copying build/lib/glances/amps/glances_nginx.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/amps
copying build/lib/glances/amps/glances_default.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/amps
copying build/lib/glances/standalone.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/server.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/web_list.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/attribute.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/config.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/compat.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/thresholds.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/webserver.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/autodiscover.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/stats_server.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
creating build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_memswap.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_ports.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_fs.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_processlist.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_ip.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_amps.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
creating build/bdist.macosx-10.6-x86_64/wheel/glances/plugins/sensors
copying build/lib/glances/plugins/sensors/__init__.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins/sensors
copying build/lib/glances/plugins/sensors/glances_batpercent.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins/sensors
copying build/lib/glances/plugins/sensors/glances_hddtemp.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins/sensors
copying build/lib/glances/plugins/glances_connections.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_cpu.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_load.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_now.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_help.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_docker.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_diskio.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_psutilversion.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_smart.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_system.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_irq.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_raid.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_cloud.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/__init__.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_sensors.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_quicklook.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_gpu.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_folders.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_processcount.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_core.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_uptime.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_alert.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_mem.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_percpu.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_wifi.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_network.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/plugins/glances_plugin.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/plugins
copying build/lib/glances/stats_client_snmp.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/events.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/timer.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/static_list.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/globals.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/client.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/secure.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/actions.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/__init__.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/logger.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
creating build/bdist.macosx-10.6-x86_64/wheel/glances/exports
copying build/lib/glances/exports/glances_riemann.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/exports
copying build/lib/glances/exports/glances_influxdb.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/exports
copying build/lib/glances/exports/glances_graph.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/exports
copying build/lib/glances/exports/glances_json.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/exports
copying build/lib/glances/exports/glances_rabbitmq.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/exports
copying build/lib/glances/exports/glances_couchdb.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/exports
copying build/lib/glances/exports/glances_cassandra.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/exports
copying build/lib/glances/exports/glances_export.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/exports
copying build/lib/glances/exports/glances_influxdb2.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/exports
copying build/lib/glances/exports/glances_opentsdb.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/exports
copying build/lib/glances/exports/__init__.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/exports
copying build/lib/glances/exports/glances_zeromq.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/exports
copying build/lib/glances/exports/glances_mqtt.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/exports
copying build/lib/glances/exports/glances_restful.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/exports
copying build/lib/glances/exports/glances_elasticsearch.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/exports
copying build/lib/glances/exports/glances_prometheus.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/exports
copying build/lib/glances/exports/glances_graphite.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/exports
copying build/lib/glances/exports/glances_csv.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/exports
copying build/lib/glances/exports/glances_kafka.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/exports
copying build/lib/glances/exports/glances_statsd.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/exports
copying build/lib/glances/processes.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/password_list.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/stats.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/snmp.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/cpu_percent.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/filter.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/outdated.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/password.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/main.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs
copying build/lib/glances/outputs/glances_bars.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs
copying build/lib/glances/outputs/glances_stdout_issue.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs
copying build/lib/glances/outputs/glances_curses.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs
copying build/lib/glances/outputs/__init__.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs
copying build/lib/glances/outputs/glances_curses_browser.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs
copying build/lib/glances/outputs/glances_bottle.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/css
copying build/lib/glances/outputs/static/css/bootstrap.less -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/css
copying build/lib/glances/outputs/static/css/variables.less -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/css
copying build/lib/glances/outputs/static/css/style.scss -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/css
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/images
copying build/lib/glances/outputs/static/images/favicon.ico -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/images
copying build/lib/glances/outputs/static/images/glances.png -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/images
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-cloud
copying build/lib/glances/outputs/static/js/components/plugin-cloud/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-cloud
copying build/lib/glances/outputs/static/js/components/plugin-cloud/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-cloud
copying build/lib/glances/outputs/static/js/components/plugin-cloud/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-cloud
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-connections
copying build/lib/glances/outputs/static/js/components/plugin-connections/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-connections
copying build/lib/glances/outputs/static/js/components/plugin-connections/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-connections
copying build/lib/glances/outputs/static/js/components/plugin-connections/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-connections
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-processcount
copying build/lib/glances/outputs/static/js/components/plugin-processcount/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-processcount
copying build/lib/glances/outputs/static/js/components/plugin-processcount/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-processcount
copying build/lib/glances/outputs/static/js/components/plugin-processcount/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-processcount
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-mem
copying build/lib/glances/outputs/static/js/components/plugin-mem/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-mem
copying build/lib/glances/outputs/static/js/components/plugin-mem/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-mem
copying build/lib/glances/outputs/static/js/components/plugin-mem/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-mem
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-ip
copying build/lib/glances/outputs/static/js/components/plugin-ip/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-ip
copying build/lib/glances/outputs/static/js/components/plugin-ip/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-ip
copying build/lib/glances/outputs/static/js/components/plugin-ip/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-ip
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-fs
copying build/lib/glances/outputs/static/js/components/plugin-fs/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-fs
copying build/lib/glances/outputs/static/js/components/plugin-fs/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-fs
copying build/lib/glances/outputs/static/js/components/plugin-fs/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-fs
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-ports
copying build/lib/glances/outputs/static/js/components/plugin-ports/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-ports
copying build/lib/glances/outputs/static/js/components/plugin-ports/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-ports
copying build/lib/glances/outputs/static/js/components/plugin-ports/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-ports
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-diskio
copying build/lib/glances/outputs/static/js/components/plugin-diskio/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-diskio
copying build/lib/glances/outputs/static/js/components/plugin-diskio/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-diskio
copying build/lib/glances/outputs/static/js/components/plugin-diskio/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-diskio
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-raid
copying build/lib/glances/outputs/static/js/components/plugin-raid/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-raid
copying build/lib/glances/outputs/static/js/components/plugin-raid/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-raid
copying build/lib/glances/outputs/static/js/components/plugin-raid/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-raid
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-process
copying build/lib/glances/outputs/static/js/components/plugin-process/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-process
copying build/lib/glances/outputs/static/js/components/plugin-process/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-process
copying build/lib/glances/outputs/static/js/components/plugin-process/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-process
copying build/lib/glances/outputs/static/js/components/index.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-load
copying build/lib/glances/outputs/static/js/components/plugin-load/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-load
copying build/lib/glances/outputs/static/js/components/plugin-load/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-load
copying build/lib/glances/outputs/static/js/components/plugin-load/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-load
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-folders
copying build/lib/glances/outputs/static/js/components/plugin-folders/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-folders
copying build/lib/glances/outputs/static/js/components/plugin-folders/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-folders
copying build/lib/glances/outputs/static/js/components/plugin-folders/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-folders
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-docker
copying build/lib/glances/outputs/static/js/components/plugin-docker/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-docker
copying build/lib/glances/outputs/static/js/components/plugin-docker/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-docker
copying build/lib/glances/outputs/static/js/components/plugin-docker/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-docker
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-processlist
copying build/lib/glances/outputs/static/js/components/plugin-processlist/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-processlist
copying build/lib/glances/outputs/static/js/components/plugin-processlist/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-processlist
copying build/lib/glances/outputs/static/js/components/plugin-processlist/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-processlist
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-irq
copying build/lib/glances/outputs/static/js/components/plugin-irq/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-irq
copying build/lib/glances/outputs/static/js/components/plugin-irq/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-irq
copying build/lib/glances/outputs/static/js/components/plugin-irq/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-irq
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-quicklook
copying build/lib/glances/outputs/static/js/components/plugin-quicklook/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-quicklook
copying build/lib/glances/outputs/static/js/components/plugin-quicklook/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-quicklook
copying build/lib/glances/outputs/static/js/components/plugin-quicklook/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-quicklook
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-memswap
copying build/lib/glances/outputs/static/js/components/plugin-memswap/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-memswap
copying build/lib/glances/outputs/static/js/components/plugin-memswap/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-memswap
copying build/lib/glances/outputs/static/js/components/plugin-memswap/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-memswap
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-uptime
copying build/lib/glances/outputs/static/js/components/plugin-uptime/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-uptime
copying build/lib/glances/outputs/static/js/components/plugin-uptime/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-uptime
copying build/lib/glances/outputs/static/js/components/plugin-uptime/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-uptime
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-sensors
copying build/lib/glances/outputs/static/js/components/plugin-sensors/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-sensors
copying build/lib/glances/outputs/static/js/components/plugin-sensors/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-sensors
copying build/lib/glances/outputs/static/js/components/plugin-sensors/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-sensors
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-mem-more
copying build/lib/glances/outputs/static/js/components/plugin-mem-more/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-mem-more
copying build/lib/glances/outputs/static/js/components/plugin-mem-more/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-mem-more
copying build/lib/glances/outputs/static/js/components/plugin-mem-more/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-mem-more
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-system
copying build/lib/glances/outputs/static/js/components/plugin-system/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-system
copying build/lib/glances/outputs/static/js/components/plugin-system/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-system
copying build/lib/glances/outputs/static/js/components/plugin-system/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-system
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-amps
copying build/lib/glances/outputs/static/js/components/plugin-amps/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-amps
copying build/lib/glances/outputs/static/js/components/plugin-amps/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-amps
copying build/lib/glances/outputs/static/js/components/plugin-amps/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-amps
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-percpu
copying build/lib/glances/outputs/static/js/components/plugin-percpu/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-percpu
copying build/lib/glances/outputs/static/js/components/plugin-percpu/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-percpu
copying build/lib/glances/outputs/static/js/components/plugin-percpu/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-percpu
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-alert
copying build/lib/glances/outputs/static/js/components/plugin-alert/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-alert
copying build/lib/glances/outputs/static/js/components/plugin-alert/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-alert
copying build/lib/glances/outputs/static/js/components/plugin-alert/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-alert
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-gpu
copying build/lib/glances/outputs/static/js/components/plugin-gpu/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-gpu
copying build/lib/glances/outputs/static/js/components/plugin-gpu/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-gpu
copying build/lib/glances/outputs/static/js/components/plugin-gpu/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-gpu
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-cpu
copying build/lib/glances/outputs/static/js/components/plugin-cpu/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-cpu
copying build/lib/glances/outputs/static/js/components/plugin-cpu/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-cpu
copying build/lib/glances/outputs/static/js/components/plugin-cpu/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-cpu
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-network
copying build/lib/glances/outputs/static/js/components/plugin-network/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-network
copying build/lib/glances/outputs/static/js/components/plugin-network/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-network
copying build/lib/glances/outputs/static/js/components/plugin-network/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-network
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/glances
copying build/lib/glances/outputs/static/js/components/glances/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/glances
copying build/lib/glances/outputs/static/js/components/glances/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/glances
copying build/lib/glances/outputs/static/js/components/glances/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/glances
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/help
copying build/lib/glances/outputs/static/js/components/help/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/help
copying build/lib/glances/outputs/static/js/components/help/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/help
copying build/lib/glances/outputs/static/js/components/help/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/help
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-wifi
copying build/lib/glances/outputs/static/js/components/plugin-wifi/controller.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-wifi
copying build/lib/glances/outputs/static/js/components/plugin-wifi/component.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-wifi
copying build/lib/glances/outputs/static/js/components/plugin-wifi/view.html -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/components/plugin-wifi
copying build/lib/glances/outputs/static/js/module.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js
copying build/lib/glances/outputs/static/js/filters.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js
copying build/lib/glances/outputs/static/js/directives.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js
copying build/lib/glances/outputs/static/js/app.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/services
copying build/lib/glances/outputs/static/js/services/favicon.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/services
copying build/lib/glances/outputs/static/js/services/plugin_helper.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/services
copying build/lib/glances/outputs/static/js/services/index.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/services
copying build/lib/glances/outputs/static/js/services/stats.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/js/services
copying build/lib/glances/outputs/static/webpack.config.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static
copying build/lib/glances/outputs/static/README.md -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/public
copying build/lib/glances/outputs/static/public/favicon.ico -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/public
copying build/lib/glances/outputs/static/public/glances.map.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/public
copying build/lib/glances/outputs/static/public/glances.js -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/public
copying build/lib/glances/outputs/static/public/87708faeed9a66b0fcdb.png -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/public
copying build/lib/glances/outputs/static/.gitignore -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static
copying build/lib/glances/outputs/static/package-lock.json -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static
copying build/lib/glances/outputs/static/package.json -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static
creating build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/templates
copying build/lib/glances/outputs/static/templates/index.html.tpl -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs/static/templates
copying build/lib/glances/outputs/glances_stdout_csv.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs
copying build/lib/glances/outputs/glances_sparklines.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs
copying build/lib/glances/outputs/glances_stdout_apidoc.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs
copying build/lib/glances/outputs/glances_stdout.py -> build/bdist.macosx-10.6-x86_64/wheel/glances/outputs
copying build/lib/glances/folder_list.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/__main__.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/ports_list.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
copying build/lib/glances/history.py -> build/bdist.macosx-10.6-x86_64/wheel/glances
running install_data
creating build/bdist.macosx-10.6-x86_64/wheel/Glances-3.2.4.2.data
creating build/bdist.macosx-10.6-x86_64/wheel/Glances-3.2.4.2.data/data
creating build/bdist.macosx-10.6-x86_64/wheel/Glances-3.2.4.2.data/data/share
creating build/bdist.macosx-10.6-x86_64/wheel/Glances-3.2.4.2.data/data/share/doc
creating build/bdist.macosx-10.6-x86_64/wheel/Glances-3.2.4.2.data/data/share/doc/glances
copying AUTHORS -> build/bdist.macosx-10.6-x86_64/wheel/Glances-3.2.4.2.data/data/share/doc/glances
copying COPYING -> build/bdist.macosx-10.6-x86_64/wheel/Glances-3.2.4.2.data/data/share/doc/glances
copying NEWS.rst -> build/bdist.macosx-10.6-x86_64/wheel/Glances-3.2.4.2.data/data/share/doc/glances
copying README.rst -> build/bdist.macosx-10.6-x86_64/wheel/Glances-3.2.4.2.data/data/share/doc/glances
copying CONTRIBUTING.md -> build/bdist.macosx-10.6-x86_64/wheel/Glances-3.2.4.2.data/data/share/doc/glances
copying conf/glances.conf -> build/bdist.macosx-10.6-x86_64/wheel/Glances-3.2.4.2.data/data/share/doc/glances
creating build/bdist.macosx-10.6-x86_64/wheel/Glances-3.2.4.2.data/data/share/man
creating build/bdist.macosx-10.6-x86_64/wheel/Glances-3.2.4.2.data/data/share/man/man1
copying docs/man/glances.1 -> build/bdist.macosx-10.6-x86_64/wheel/Glances-3.2.4.2.data/data/share/man/man1
running install_egg_info
Copying Glances.egg-info to build/bdist.macosx-10.6-x86_64/wheel/Glances-3.2.4.2-py3.9.egg-info
running install_scripts
adding license file "COPYING" (matched pattern "COPYING*")
adding license file "AUTHORS" (matched pattern "AUTHORS*")
creating build/bdist.macosx-10.6-x86_64/wheel/Glances-3.2.4.2.dist-info/WHEEL
creating 'dist/Glances-3.2.4.2-py3-none-any.whl' and adding 'build/bdist.macosx-10.6-x86_64/wheel' to it
adding 'Glances-3.2.4.2.data/data/share/doc/glances/AUTHORS'
adding 'Glances-3.2.4.2.data/data/share/doc/glances/CONTRIBUTING.md'
adding 'Glances-3.2.4.2.data/data/share/doc/glances/COPYING'
adding 'Glances-3.2.4.2.data/data/share/doc/glances/NEWS.rst'
adding 'Glances-3.2.4.2.data/data/share/doc/glances/README.rst'
adding 'Glances-3.2.4.2.data/data/share/doc/glances/glances.conf'
adding 'Glances-3.2.4.2.data/data/share/man/man1/glances.1'
adding 'glances/__init__.py'
adding 'glances/__main__.py'
adding 'glances/actions.py'
adding 'glances/amps_list.py'
adding 'glances/attribute.py'
adding 'glances/autodiscover.py'
adding 'glances/client.py'
adding 'glances/client_browser.py'
adding 'glances/compat.py'
adding 'glances/config.py'
adding 'glances/cpu_percent.py'
adding 'glances/events.py'
adding 'glances/filter.py'
adding 'glances/folder_list.py'
adding 'glances/globals.py'
adding 'glances/history.py'
adding 'glances/logger.py'
adding 'glances/main.py'
adding 'glances/outdated.py'
adding 'glances/password.py'
adding 'glances/password_list.py'
adding 'glances/ports_list.py'
adding 'glances/processes.py'
adding 'glances/secure.py'
adding 'glances/server.py'
adding 'glances/snmp.py'
adding 'glances/standalone.py'
adding 'glances/static_list.py'
adding 'glances/stats.py'
adding 'glances/stats_client.py'
adding 'glances/stats_client_snmp.py'
adding 'glances/stats_server.py'
adding 'glances/thresholds.py'
adding 'glances/timer.py'
adding 'glances/web_list.py'
adding 'glances/webserver.py'
adding 'glances/amps/__init__.py'
adding 'glances/amps/glances_amp.py'
adding 'glances/amps/glances_default.py'
adding 'glances/amps/glances_nginx.py'
adding 'glances/amps/glances_systemd.py'
adding 'glances/amps/glances_systemv.py'
adding 'glances/exports/__init__.py'
adding 'glances/exports/glances_cassandra.py'
adding 'glances/exports/glances_couchdb.py'
adding 'glances/exports/glances_csv.py'
adding 'glances/exports/glances_elasticsearch.py'
adding 'glances/exports/glances_export.py'
adding 'glances/exports/glances_graph.py'
adding 'glances/exports/glances_graphite.py'
adding 'glances/exports/glances_influxdb.py'
adding 'glances/exports/glances_influxdb2.py'
adding 'glances/exports/glances_json.py'
adding 'glances/exports/glances_kafka.py'
adding 'glances/exports/glances_mqtt.py'
adding 'glances/exports/glances_opentsdb.py'
adding 'glances/exports/glances_prometheus.py'
adding 'glances/exports/glances_rabbitmq.py'
adding 'glances/exports/glances_restful.py'
adding 'glances/exports/glances_riemann.py'
adding 'glances/exports/glances_statsd.py'
adding 'glances/exports/glances_zeromq.py'
adding 'glances/outputs/__init__.py'
adding 'glances/outputs/glances_bars.py'
adding 'glances/outputs/glances_bottle.py'
adding 'glances/outputs/glances_curses.py'
adding 'glances/outputs/glances_curses_browser.py'
adding 'glances/outputs/glances_sparklines.py'
adding 'glances/outputs/glances_stdout.py'
adding 'glances/outputs/glances_stdout_apidoc.py'
adding 'glances/outputs/glances_stdout_csv.py'
adding 'glances/outputs/glances_stdout_issue.py'
adding 'glances/outputs/static/.gitignore'
adding 'glances/outputs/static/README.md'
adding 'glances/outputs/static/package-lock.json'
adding 'glances/outputs/static/package.json'
adding 'glances/outputs/static/webpack.config.js'
adding 'glances/outputs/static/css/bootstrap.less'
adding 'glances/outputs/static/css/style.scss'
adding 'glances/outputs/static/css/variables.less'
adding 'glances/outputs/static/images/favicon.ico'
adding 'glances/outputs/static/images/glances.png'
adding 'glances/outputs/static/js/app.js'
adding 'glances/outputs/static/js/directives.js'
adding 'glances/outputs/static/js/filters.js'
adding 'glances/outputs/static/js/module.js'
adding 'glances/outputs/static/js/components/index.js'
adding 'glances/outputs/static/js/components/glances/component.js'
adding 'glances/outputs/static/js/components/glances/controller.js'
adding 'glances/outputs/static/js/components/glances/view.html'
adding 'glances/outputs/static/js/components/help/component.js'
adding 'glances/outputs/static/js/components/help/controller.js'
adding 'glances/outputs/static/js/components/help/view.html'
adding 'glances/outputs/static/js/components/plugin-alert/component.js'
adding 'glances/outputs/static/js/components/plugin-alert/controller.js'
adding 'glances/outputs/static/js/components/plugin-alert/view.html'
adding 'glances/outputs/static/js/components/plugin-amps/component.js'
adding 'glances/outputs/static/js/components/plugin-amps/controller.js'
adding 'glances/outputs/static/js/components/plugin-amps/view.html'
adding 'glances/outputs/static/js/components/plugin-cloud/component.js'
adding 'glances/outputs/static/js/components/plugin-cloud/controller.js'
adding 'glances/outputs/static/js/components/plugin-cloud/view.html'
adding 'glances/outputs/static/js/components/plugin-connections/component.js'
adding 'glances/outputs/static/js/components/plugin-connections/controller.js'
adding 'glances/outputs/static/js/components/plugin-connections/view.html'
adding 'glances/outputs/static/js/components/plugin-cpu/component.js'
adding 'glances/outputs/static/js/components/plugin-cpu/controller.js'
adding 'glances/outputs/static/js/components/plugin-cpu/view.html'
adding 'glances/outputs/static/js/components/plugin-diskio/component.js'
adding 'glances/outputs/static/js/components/plugin-diskio/controller.js'
adding 'glances/outputs/static/js/components/plugin-diskio/view.html'
adding 'glances/outputs/static/js/components/plugin-docker/component.js'
adding 'glances/outputs/static/js/components/plugin-docker/controller.js'
adding 'glances/outputs/static/js/components/plugin-docker/view.html'
adding 'glances/outputs/static/js/components/plugin-folders/component.js'
adding 'glances/outputs/static/js/components/plugin-folders/controller.js'
adding 'glances/outputs/static/js/components/plugin-folders/view.html'
adding 'glances/outputs/static/js/components/plugin-fs/component.js'
adding 'glances/outputs/static/js/components/plugin-fs/controller.js'
adding 'glances/outputs/static/js/components/plugin-fs/view.html'
adding 'glances/outputs/static/js/components/plugin-gpu/component.js'
adding 'glances/outputs/static/js/components/plugin-gpu/controller.js'
adding 'glances/outputs/static/js/components/plugin-gpu/view.html'
adding 'glances/outputs/static/js/components/plugin-ip/component.js'
adding 'glances/outputs/static/js/components/plugin-ip/controller.js'
adding 'glances/outputs/static/js/components/plugin-ip/view.html'
adding 'glances/outputs/static/js/components/plugin-irq/component.js'
adding 'glances/outputs/static/js/components/plugin-irq/controller.js'
adding 'glances/outputs/static/js/components/plugin-irq/view.html'
adding 'glances/outputs/static/js/components/plugin-load/component.js'
adding 'glances/outputs/static/js/components/plugin-load/controller.js'
adding 'glances/outputs/static/js/components/plugin-load/view.html'
adding 'glances/outputs/static/js/components/plugin-mem/component.js'
adding 'glances/outputs/static/js/components/plugin-mem/controller.js'
adding 'glances/outputs/static/js/components/plugin-mem/view.html'
adding 'glances/outputs/static/js/components/plugin-mem-more/component.js'
adding 'glances/outputs/static/js/components/plugin-mem-more/controller.js'
adding 'glances/outputs/static/js/components/plugin-mem-more/view.html'
adding 'glances/outputs/static/js/components/plugin-memswap/component.js'
adding 'glances/outputs/static/js/components/plugin-memswap/controller.js'
adding 'glances/outputs/static/js/components/plugin-memswap/view.html'
adding 'glances/outputs/static/js/components/plugin-network/component.js'
adding 'glances/outputs/static/js/components/plugin-network/controller.js'
adding 'glances/outputs/static/js/components/plugin-network/view.html'
adding 'glances/outputs/static/js/components/plugin-percpu/component.js'
adding 'glances/outputs/static/js/components/plugin-percpu/controller.js'
adding 'glances/outputs/static/js/components/plugin-percpu/view.html'
adding 'glances/outputs/static/js/components/plugin-ports/component.js'
adding 'glances/outputs/static/js/components/plugin-ports/controller.js'
adding 'glances/outputs/static/js/components/plugin-ports/view.html'
adding 'glances/outputs/static/js/components/plugin-process/component.js'
adding 'glances/outputs/static/js/components/plugin-process/controller.js'
adding 'glances/outputs/static/js/components/plugin-process/view.html'
adding 'glances/outputs/static/js/components/plugin-processcount/component.js'
adding 'glances/outputs/static/js/components/plugin-processcount/controller.js'
adding 'glances/outputs/static/js/components/plugin-processcount/view.html'
adding 'glances/outputs/static/js/components/plugin-processlist/component.js'
adding 'glances/outputs/static/js/components/plugin-processlist/controller.js'
adding 'glances/outputs/static/js/components/plugin-processlist/view.html'
adding 'glances/outputs/static/js/components/plugin-quicklook/component.js'
adding 'glances/outputs/static/js/components/plugin-quicklook/controller.js'
adding 'glances/outputs/static/js/components/plugin-quicklook/view.html'
adding 'glances/outputs/static/js/components/plugin-raid/component.js'
adding 'glances/outputs/static/js/components/plugin-raid/controller.js'
adding 'glances/outputs/static/js/components/plugin-raid/view.html'
adding 'glances/outputs/static/js/components/plugin-sensors/component.js'
adding 'glances/outputs/static/js/components/plugin-sensors/controller.js'
adding 'glances/outputs/static/js/components/plugin-sensors/view.html'
adding 'glances/outputs/static/js/components/plugin-system/component.js'
adding 'glances/outputs/static/js/components/plugin-system/controller.js'
adding 'glances/outputs/static/js/components/plugin-system/view.html'
adding 'glances/outputs/static/js/components/plugin-uptime/component.js'
adding 'glances/outputs/static/js/components/plugin-uptime/controller.js'
adding 'glances/outputs/static/js/components/plugin-uptime/view.html'
adding 'glances/outputs/static/js/components/plugin-wifi/component.js'
adding 'glances/outputs/static/js/components/plugin-wifi/controller.js'
adding 'glances/outputs/static/js/components/plugin-wifi/view.html'
adding 'glances/outputs/static/js/services/favicon.js'
adding 'glances/outputs/static/js/services/index.js'
adding 'glances/outputs/static/js/services/plugin_helper.js'
adding 'glances/outputs/static/js/services/stats.js'
adding 'glances/outputs/static/public/87708faeed9a66b0fcdb.png'
adding 'glances/outputs/static/public/favicon.ico'
adding 'glances/outputs/static/public/glances.js'
adding 'glances/outputs/static/public/glances.map.js'
adding 'glances/outputs/static/templates/index.html.tpl'
adding 'glances/plugins/__init__.py'
adding 'glances/plugins/glances_alert.py'
adding 'glances/plugins/glances_amps.py'
adding 'glances/plugins/glances_cloud.py'
adding 'glances/plugins/glances_connections.py'
adding 'glances/plugins/glances_core.py'
adding 'glances/plugins/glances_cpu.py'
adding 'glances/plugins/glances_diskio.py'
adding 'glances/plugins/glances_docker.py'
adding 'glances/plugins/glances_folders.py'
adding 'glances/plugins/glances_fs.py'
adding 'glances/plugins/glances_gpu.py'
adding 'glances/plugins/glances_help.py'
adding 'glances/plugins/glances_ip.py'
adding 'glances/plugins/glances_irq.py'
adding 'glances/plugins/glances_load.py'
adding 'glances/plugins/glances_mem.py'
adding 'glances/plugins/glances_memswap.py'
adding 'glances/plugins/glances_network.py'
adding 'glances/plugins/glances_now.py'
adding 'glances/plugins/glances_percpu.py'
adding 'glances/plugins/glances_plugin.py'
adding 'glances/plugins/glances_ports.py'
adding 'glances/plugins/glances_processcount.py'
adding 'glances/plugins/glances_processlist.py'
adding 'glances/plugins/glances_psutilversion.py'
adding 'glances/plugins/glances_quicklook.py'
adding 'glances/plugins/glances_raid.py'
adding 'glances/plugins/glances_sensors.py'
adding 'glances/plugins/glances_smart.py'
adding 'glances/plugins/glances_system.py'
adding 'glances/plugins/glances_uptime.py'
adding 'glances/plugins/glances_wifi.py'
adding 'glances/plugins/sensors/__init__.py'
adding 'glances/plugins/sensors/glances_batpercent.py'
adding 'glances/plugins/sensors/glances_hddtemp.py'
adding 'Glances-3.2.4.2.dist-info/AUTHORS'
adding 'Glances-3.2.4.2.dist-info/COPYING'
adding 'Glances-3.2.4.2.dist-info/METADATA'
adding 'Glances-3.2.4.2.dist-info/WHEEL'
adding 'Glances-3.2.4.2.dist-info/entry_points.txt'
adding 'Glances-3.2.4.2.dist-info/top_level.txt'
adding 'Glances-3.2.4.2.dist-info/RECORD'
removing build/bdist.macosx-10.6-x86_64/wheel
Finished executing setuptoolsBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/private/tmp/nix-build-glances-3.2.4.2.drv-0/source/dist /private/tmp/nix-build-glances-3.2.4.2.drv-0/source
Processing ./Glances-3.2.4.2-py3-none-any.whl
Requirement already satisfied: future in /nix/store/v9hbsp7l5fvfnr36bvarwwflxk69pfl1-python3.9-future-0.18.2/lib/python3.9/site-packages (from Glances==3.2.4.2) (0.18.2)
Requirement already satisfied: defusedxml in /nix/store/2qxibjyc2q9bm5lv86kf814kplq48krd-python3.9-defusedxml-0.7.1/lib/python3.9/site-packages (from Glances==3.2.4.2) (0.7.1)
Requirement already satisfied: packaging in /nix/store/9bdilr6sq8xylqyr4ds4kb4z06p61n7g-python3.9-packaging-20.9/lib/python3.9/site-packages (from Glances==3.2.4.2) (20.9)
Requirement already satisfied: psutil>=5.3.0 in /nix/store/b2dc27llh87w6rfsria1dvs0rrgb55dh-python3.9-psutil-5.8.0/lib/python3.9/site-packages (from Glances==3.2.4.2) (5.8.0)
Requirement already satisfied: pyparsing>=2.0.2 in /nix/store/fb9lzw4ig4g5w3v5n9ldsi1si807v8jq-python3.9-pyparsing-2.4.7/lib/python3.9/site-packages (from packaging->Glances==3.2.4.2) (2.4.7)
Installing collected packages: Glances
Successfully installed Glances-3.2.4.2
/private/tmp/nix-build-glances-3.2.4.2.drv-0/source
Finished executing pipInstallPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
gzipping man pages under /nix/store/627az17cl6hg0mnwwjdc8zfp7b3kxnfx-glances-3.2.4.2/share/man/
strip is /nix/store/bx4prwlqjf856w4swv6vdz7v9avhwixy-cctools-binutils-darwin-949.0.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/627az17cl6hg0mnwwjdc8zfp7b3kxnfx-glances-3.2.4.2/lib  /nix/store/627az17cl6hg0mnwwjdc8zfp7b3kxnfx-glances-3.2.4.2/bin 
patching script interpreter paths in /nix/store/627az17cl6hg0mnwwjdc8zfp7b3kxnfx-glances-3.2.4.2
Rewriting #!/nix/store/x0fw0l4d6zwgfdwbpp23iwhm3c6a1hh3-python3-3.9.6/bin/python3.9 to #!/nix/store/x0fw0l4d6zwgfdwbpp23iwhm3c6a1hh3-python3-3.9.6
wrapping `/nix/store/627az17cl6hg0mnwwjdc8zfp7b3kxnfx-glances-3.2.4.2/bin/glances'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
no Makefile or custom installCheckPhase, doing nothing
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "setuptoolsCheckPhase" }
setuptoolsCheckPhase
Executing setuptoolsCheckPhase
running test
Unitary tests for Glances 3.2.4.2

==============================================================================
INFO: [TEST_000] Test the stats update function
ERROR: Stats update failed: unsupported operand type(s) for *: 'int' and 'NoneType'
F
==============================================================================
INFO: [TEST_001] Check the mandatory plugins list: system, cpu, load, mem, memswap, network, diskio, fs
.
==============================================================================
INFO: [TEST_002] Check SYSTEM stats: hostname, os_name
F
==============================================================================
INFO: [TEST_003] Check mandatory CPU stats: system, user, idle
INFO: CPU stats: {'total': 14.5, 'user': 13.0, 'nice': 0.0, 'system': 1.5, 'idle': 85.5, 'time_since_update': 1, 'cpucore': None, 'ctx_switches': 0, 'interrupts': 0, 'soft_interrupts': 0, 'syscalls': 0}
.
==============================================================================
INFO: [TEST_004] Check LOAD stats: cpucore, min1, min5, min15
F
==============================================================================
INFO: [TEST_005] Check MEM stats: available, used, free, total
F
==============================================================================
INFO: [TEST_006] Check SWAP stats: used, free, total
INFO: SWAP stats: {'total': 4294967296, 'used': 3082289152, 'free': 1212678144, 'percent': 71.8, 'sin': 893914509312, 'sout': 6894419968, 'time_since_update': 1}
.
==============================================================================
INFO: [TEST_007] Check NETWORK stats
INFO: NETWORK stats: []
.
==============================================================================
INFO: [TEST_008] Check DISKIO stats
INFO: diskio stats: []
.
==============================================================================
INFO: [TEST_009] Check FS stats
INFO: FS stats: []
.
==============================================================================
INFO: [TEST_010] Check PROCESS stats
INFO: PROCESS count stats: {}
INFO: PROCESS list stats: 0 items in the list
.
==============================================================================
INFO: [TEST_011] Check FOLDER stats
INFO: Folders stats: []
.
==============================================================================
INFO: [TEST_012] Check IP stats
INFO: IP stats: {'address': '192.168.0.10', 'mask': '255.255.255.0', 'mask_cidr': 24, 'gateway': '192.168.0.1', 'public_address': None}
.ss
==============================================================================
INFO: [TEST_015] Check sorted stats method
.
==============================================================================
INFO: [TEST_015] Subsampling
.
==============================================================================
INFO: [TEST_016] Check SMART stats: DeviceName
INFO: Not admin, SMART list should be empty
INFO: SMART stats: {}
.
==============================================================================
INFO: [TEST_094] Thresholds
.
==============================================================================
INFO: [TEST_095] Mandatories methods
.
==============================================================================
INFO: [TEST_096] Test views
.
==============================================================================
INFO: [TEST_097] Test attribute
.
==============================================================================
INFO: [TEST_098] Test history
.
==============================================================================
INFO: [TEST_099] Test progress bar
.
==============================================================================
INFO: [TEST_100] Secure functions
/nix/store/x0fw0l4d6zwgfdwbpp23iwhm3c6a1hh3-python3-3.9.6/lib/python3.9/subprocess.py:1052: ResourceWarning: subprocess 82700 is still running
  _warn("subprocess %s is still running" % self.pid,
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/private/tmp/nix-build-glances-3.2.4.2.drv-0/source/glances/secure.py:71: ResourceWarning: unclosed file <_io.BufferedReader name=6>
  p_last = p
ResourceWarning: Enable tracemalloc to get the object allocation traceback
.
==============================================================================
INFO: [TEST_999] Free the stats
.
======================================================================
FAIL: test_000_update (__main__.TestGlances)
Update stats (mandatory step for all the stats).
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-glances-3.2.4.2.drv-0/source/unitest.py", line 69, in test_000_update
    stats.update()
TypeError: unsupported operand type(s) for *: 'int' and 'NoneType'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/private/tmp/nix-build-glances-3.2.4.2.drv-0/source/unitest.py", line 72, in test_000_update
    self.assertTrue(False)
AssertionError: False is not true

======================================================================
FAIL: test_002_system (__main__.TestGlances)
Check SYSTEM plugin.
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-glances-3.2.4.2.drv-0/source/unitest.py", line 97, in test_002_system
    self.assertTrue(stat in stats_grab, msg='Cannot find key: %s' % stat)
AssertionError: False is not true : Cannot find key: hostname

======================================================================
FAIL: test_004_load (__main__.TestGlances)
Check LOAD plugin.
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-glances-3.2.4.2.drv-0/source/unitest.py", line 121, in test_004_load
    self.assertTrue(stat in stats_grab, msg='Cannot find key: %s' % stat)
AssertionError: False is not true : Cannot find key: cpucore

======================================================================
FAIL: test_005_mem (__main__.TestGlances)
Check MEM plugin.
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-glances-3.2.4.2.drv-0/source/unitest.py", line 133, in test_005_mem
    self.assertTrue(stat in stats_grab, msg='Cannot find key: %s' % stat)
AssertionError: False is not true : Cannot find key: available

----------------------------------------------------------------------
Ran 26 tests in 0.058s

FAILED (failures=4, skipped=2)
```
