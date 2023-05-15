From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elk7: 7.17.4 -> 7.17.9
Date: Mon, 15 May 2023 13:39:08 +0000
Message-ID: <228412.c1547878414@nixpkgs.nixlore.dev>
In-Reply-To: <228412@nixpkgs.nixlore.dev>
References: <228412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228412#issuecomment-1547878414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 228412` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

17 packages built:

- elasticsearch (elasticsearch7)
- elasticsearchPlugins.analysis-icu
- elasticsearchPlugins.analysis-kuromoji
- elasticsearchPlugins.analysis-lemmagen
- elasticsearchPlugins.analysis-phonetic
- elasticsearchPlugins.discovery-ec2
- elasticsearchPlugins.ingest-attachment
- elasticsearchPlugins.repository-gcs
- elasticsearchPlugins.repository-s3
- elasticsearchPlugins.search-guard
- filebeat (filebeat7)
- heartbeat (heartbeat7)
- kibana (kibana7)
- logstash (logstash7)
- logstash7-oss
- metricbeat (metricbeat7)
- packetbeat (packetbeat7)

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

elasticsearch:

warning: EvalError
Cannot evaluate attribute ‘elasticsearch’ in ‘/nix/store/qb6yjzvyz2gswjq6hkygjqj6yk8vhma8-nixpkgs’.

filebeat:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

warning: EvalError
Cannot evaluate attribute ‘filebeat’ in ‘/nix/store/qb6yjzvyz2gswjq6hkygjqj6yk8vhma8-nixpkgs’.

heartbeat:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/mbsnszgpxd8q86lbrx8cxivqzgwgwl9x-heartbeat-7.17.9' from 'daemon'
When evaluating attribute ‘heartbeat’:
warning: license-missing
Package is missing a license.

Near pkgs/build-support/go/module.nix:320:5:
```
    |
320 |     meta = {
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/build-support/go/module.nix:320:5:
```
    |
320 |     meta = {
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

logstash7-oss:

warning: EvalError
Cannot evaluate attribute ‘logstash7-oss’ in ‘/nix/store/qb6yjzvyz2gswjq6hkygjqj6yk8vhma8-nixpkgs’.

logstash:

warning: EvalError
Cannot evaluate attribute ‘logstash’ in ‘/nix/store/qb6yjzvyz2gswjq6hkygjqj6yk8vhma8-nixpkgs’.

metricbeat:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/h80xx6hwfw0j8vfwz4qfxdm2pfxcc4rk-metricbeat-7.17.9' from 'daemon'
When evaluating attribute ‘metricbeat’:
warning: license-missing
Package is missing a license.

Near pkgs/build-support/go/module.nix:320:5:
```
    |
320 |     meta = {
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/build-support/go/module.nix:320:5:
```
    |
320 |     meta = {
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

packetbeat:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

warning: EvalError
Cannot evaluate attribute ‘packetbeat’ in ‘/nix/store/qb6yjzvyz2gswjq6hkygjqj6yk8vhma8-nixpkgs’.
