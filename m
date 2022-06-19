From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud 21 -> 22 upgrade fails during upgrade of files app on 21.05
Date: Sun, 19 Jun 2022 22:02:52 +0000
Message-ID: <133021.c1159817911@nixpkgs.nixlore.dev>
In-Reply-To: <133021@nixpkgs.nixlore.dev>
References: <133021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133021#issuecomment-1159817911
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem on the upgrade to 22.05. Disabled all apps, no dice. From 22.2.7 -> 23.0.5.

> UnexpectedValueException: The files of the app "files" were not correctly replaced before running the update

```
Enabled:
  - cloud_federation_api: 1.5.0
  - dav: 1.20.0
  - federatedfilesharing: 1.12.0
  - files: 1.17.0
  - lookup_server_connector: 1.10.0
  - oauth2: 1.10.0
  - provisioning_api: 1.12.0
  - settings: 1.4.0
  - twofactor_backupcodes: 1.11.0
  - viewer: 1.6.0
  - workflowengine: 2.4.0
Disabled:
  - accessibility: 1.8.0
  - activity: 2.15.0
  - admin_audit
  - circles: 22.3.1
  - comments: 1.12.0
  - contactsinteraction: 1.3.0
  - dashboard: 7.1.0
  - encryption
  - federation: 1.12.0
  - files_external
  - files_pdfviewer: 2.3.1
  - files_rightclick: 1.1.0
  - files_sharing: 1.14.0
  - files_trashbin: 1.12.0
  - files_versions: 1.15.0
  - files_videoplayer: 1.11.0
  - firstrunwizard: 2.11.0
  - logreader: 2.7.0
  - nextcloud_announcements: 1.11.0
  - notifications: 2.10.1
  - password_policy: 1.12.0
  - photos: 1.4.0
  - privacy: 1.6.0
  - recommendations: 1.1.0
  - serverinfo: 1.12.0
  - sharebymail: 1.12.0
  - support: 1.5.0
  - survey_client: 1.10.0
  - systemtags: 1.12.0
  - text: 3.3.1
  - theming: 1.13.0
  - updatenotification: 1.12.0
  - user_ldap: 1.12.2
  - user_status: 1.2.0
  - weather_status: 1.2.0
```

Is it a funny coincidence, that the host is also named files?
