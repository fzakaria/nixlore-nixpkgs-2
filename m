From: "nivadis" <nivadis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.prometheus.exporters.nextcloud, with 0.5.1 not able to use nextcloud auth token
Date: Wed, 08 Jun 2022 07:15:56 +0000
Message-ID: <176849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176849
X-GitHub-Login: nivadis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
when i try to use a auth token instead of admin user account, it failed to build.
``
error: The option `services.prometheus.exporters.nextcloud.passwordFile' is used but not defined.
``
### Steps To Reproduce
Steps to reproduce the behavior:
use nextcloud exporter without username and password

i removed the options ``.username`` and ``.passwordFile``
and added ``.extraFlags = [ "--auth-token @/root/nextcloud-exporter-tokenfile" ];``

### Expected behavior
on cli with correct parameters the service runs smoothly


### Notify maintainers
@Ma27 @ajs124

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176849
