From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] python3Packages.azure*: bump
Date: Fri, 14 Jan 2022 00:24:06 +0000
Message-ID: <154947.c1012638223@nixpkgs.nixlore.dev>
In-Reply-To: <154947@nixpkgs.nixlore.dev>
References: <154947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154947#issuecomment-1012638223
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failures are broken on master

```
https://github.com/NixOS/nixpkgs/pull/154947

7 packages failed to build:
python310Packages.django-rq python310Packages.dnachisel python310Packages.flametree python310Packages.sentry-sdk python310Packages.wandb python310Packages.weasyprint python310Packages.xml2rfc

91 packages built:
alerta-server azure-cli barman coloredlogs cura cwltool executor git-annex-remote-dbx git-annex-remote-googledrive gns3-gui gns3-server humanfriendly moodle-dl moz-phab ocrmypdf octoprint paperless-ng python310Packages.azure-eventhub python310Packages.azure-identity python310Packages.azure-mgmt-apimanagement python310Packages.azure-mgmt-applicationinsights python310Packages.azure-mgmt-datafactory python310Packages.azure-mgmt-eventgrid python310Packages.azure-mgmt-imagebuilder python310Packages.azure-mgmt-netapp python310Packages.azure-mgmt-web python310Packages.azure-servicebus python310Packages.azure-servicefabric python310Packages.azure-synapse-artifacts python310Packages.capturer python310Packages.celery python310Packages.coloredlogs python310Packages.django-raster python310Packages.djmail python310Packages.executor python310Packages.flower python310Packages.humanfriendly python310Packages.kombu python310Packages.locationsharinglib python310Packages.msal-extensions python310Packages.ocrmypdf python310Packages.property-manager python310Packages.pysmart python310Packages.uamqp python310Packages.update-dotdee python310Packages.zigpy-znp python39Packages.azure-eventhub python39Packages.azure-identity python39Packages.azure-mgmt-apimanagement python39Packages.azure-mgmt-applicationinsights python39Packages.azure-mgmt-datafactory python39Packages.azure-mgmt-eventgrid python39Packages.azure-mgmt-imagebuilder python39Packages.azure-mgmt-netapp python39Packages.azure-mgmt-web python39Packages.azure-servicebus python39Packages.azure-servicefabric python39Packages.azure-synapse-artifacts python39Packages.capturer python39Packages.celery python39Packages.django-raster python39Packages.django-rq python39Packages.djmail python39Packages.dnachisel python39Packages.flametree python39Packages.flower python39Packages.kombu python39Packages.locationsharinglib python39Packages.msal-extensions python39Packages.property-manager python39Packages.pysmart python39Packages.sentry-sdk python39Packages.uamqp update-dotdee python39Packages.wandb python39Packages.weasyprint xml2rfc python39Packages.zigpy-znp rotate-backups sourcehut.buildsrht sourcehut.coresrht sourcehut.dispatchsrht sourcehut.gitsrht sourcehut.hgsrht sourcehut.hubsrht sourcehut.listssrht sourcehut.mansrht sourcehut.metasrht sourcehut.pastesrht sourcehut.todosrht tribler
```
