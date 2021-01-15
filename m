From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.azure*: bump
Date: Fri, 15 Jan 2021 22:13:36 +0000
Message-ID: <109473.c761225704@nixpkgs.nixlore.dev>
In-Reply-To: <109473@nixpkgs.nixlore.dev>
References: <109473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109473#issuecomment-761225704
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109473` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

7 packages marked as broken and skipped:

- python39Packages.azure-mgmt-loganalytics
- python39Packages.azure-mgmt-monitor
- python39Packages.azure-servicebus
- python39Packages.azure-storage-blob
- python39Packages.azure-storage-file-share
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy

  5 packages failed to build and are new build failures:

- python37Packages.azure-servicebus: log was empty
- python37Packages.uamqp: log https://termbin.com/o7e2 <https://termbin.com/o7e2>
- python38Packages.azure-servicebus: log was empty
- python38Packages.uamqp: log https://termbin.com/r2i5 <https://termbin.com/r2i5>
- python39Packages.uamqp: log https://termbin.com/fm1h <https://termbin.com/fm1h>

15 packages built:

- appdaemon
- azure-cli
- dvc-with-remotes
- python37Packages.azure-mgmt-loganalytics
- python37Packages.azure-mgmt-monitor
- python37Packages.azure-storage-blob
- python37Packages.azure-storage-file-share
- python37Packages.snowflake-connector-python
- python37Packages.snowflake-sqlalchemy
- python38Packages.azure-mgmt-loganalytics
- python38Packages.azure-mgmt-monitor
- python38Packages.azure-storage-blob
- python38Packages.azure-storage-file-share
- python38Packages.snowflake-connector-python
- python38Packages.snowflake-sqlalchemy
