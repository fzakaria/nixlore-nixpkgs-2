From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apache-airflow: fix dependencies
Date: Mon, 08 Mar 2021 09:26:29 +0000
Message-ID: <115354.r606100001@nixpkgs.nixlore.dev>
In-Reply-To: <115354@nixpkgs.nixlore.dev>
References: <115354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115354#pullrequestreview-606100001
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Chardet has license `lgpl21Plus` and needs to be disabled for Python < 3.6.
We would need to add a version for Python 2.7:
```
36 packages removed:
buttersink (†0.6.9) carddav (†0.1-2014-02-26) cloudmonkey (†5.3.3) datadog-agent (†6.11.2) dd-agent (†5.11.2) euca2ools (†2.1.4) fMBT (†0.42) gmvault (†1.9.1) gnss-sdr (†0.0.13) gnuradio (†3.7.14.0) gnuradio-wrapped (†3.7.14.0) gnuradio-wrapped (†3.7.14.0) gr-ais (†2015-12-20) gr-ais (†2015-12-20) gr-gsm (†2016-08-25) gr-gsm (†2016-08-25) gr-limesdr (†2.0.0) gr-limesdr (†2.0.0) gr-nacl (†2017-04-10) gr-nacl (†2017-04-10) gr-osmosdr (†0.1.5) gr-osmosdr (†0.1.5) gr-rds (†1.1.0) gr-rds (†1.1.0) natron (†2.3.15) ocropus (†1.3.3) opae (†1.0.0) python2.7-bitbucket-cli (†0.5.1) python2.7-deluge (†1.3.15) python2.7-rainbowstream (†1.5.2) python2.7-yubikey-neo-manager (†1.4.0) python2nix (†20140927) qradiolink (†0.5.0) qweechat-unstable (†2016-07-29) tsung (†1.7.0) zabbix-cli (†2.2.1)
```
