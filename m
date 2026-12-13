From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyspnego: 0.12.4 -> 0.13.0
Date: Sun, 13 Dec 2026 12:33:10 +0000
Message-ID: <601223.c7672256853@nixpkgs.nixlore.dev>
In-Reply-To: <601223@nixpkgs.nixlore.dev>
References: <601223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601223#issuecomment-7672256853
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601223`
Commit: `793458d0dbb059ed90b425f0c5477dad0c554815`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python314Packages.otcextensions
- python313Packages.otcextensions

  ✅ 120 packages built:

- aws-adfs
- glanceclient
- barbicanclient
- ntdswolf
- conkeyscan
- ironicclient
- atomic-operator
- dirsearch
- manilaclient
- adscan
- fedpkg
- mistralclient
- evil-winrm-py
- python313Packages.dpapi-ng
- python313Packages.aws-adfs
- openstackclient
- neutronclient
- knowsmore
- python313Packages.httpx-ntlm
- powerview
- heatclient
- prowler
- python313Packages.exchangelib
- python313Packages.atlassian-python-api
- magnumclient
- pyinfra
- python313Packages.pyspnego
- python313Packages.httpie-ntlm
- python313Packages.presto-python-client
- openstackclient-full
- python313Packages.keystoneauth1
- python313Packages.bodhi-client
- python313Packages.python-barbicanclient
- python313Packages.pypsrp
- python313Packages.osc-lib
- python313Packages.osc-placement
- python313Packages.python-keystoneclient
- python313Packages.python-ironicclient
- python313Packages.openstacksdk
- python313Packages.python-designateclient
- python313Packages.python-octaviaclient
- python313Packages.python-glanceclient
- python313Packages.os-client-config
- python313Packages.python-swiftclient
- python313Packages.python-manilaclient
- python313Packages.python-openstackclient
- python313Packages.python-heatclient
- python313Packages.python-zunclient
- python313Packages.pywinrm
- python313Packages.requests-credssp
- python313Packages.requests-kerberos
- python313Packages.requests-ntlm
- python313Packages.smbprotocol
- python313Packages.trino
- python313Packages.python-watcherclient
- python314Packages.aodhclient
- python314Packages.atlassian-python-api
- python314Packages.aws-adfs
- python313Packages.python-magnumclient
- python314Packages.dpapi-ng
- python314Packages.exchangelib
- python314Packages.bodhi-client
- python314Packages.httpx-ntlm
- python314Packages.keystoneauth1
- python314Packages.openstacksdk
- python313Packages.pytest-testinfra
- python313Packages.python-zaqarclient
- python314Packages.osc-placement
- python313Packages.python-tds
- python314Packages.presto-python-client
- python313Packages.aodhclient
- python314Packages.osc-lib
- python314Packages.pyspnego
- python314Packages.pytest-testinfra
- python314Packages.python-barbicanclient
- python314Packages.pypsrp
- python314Packages.python-designateclient
- python313Packages.pyinfra
- python313Packages.python-mistralclient
- python314Packages.python-ironicclient
- python314Packages.python-keystoneclient
- python314Packages.python-magnumclient
- python314Packages.python-manilaclient
- python314Packages.python-mistralclient
- python314Packages.python-neutronclient
- python313Packages.python-cinderclient
- python314Packages.dirsearch
- python314Packages.python-openstackclient
- python314Packages.python-swiftclient
- nagstamon
- python313Packages.python-troveclient
- python314Packages.python-watcherclient
- python314Packages.python-zaqarclient
- python314Packages.python-heatclient
- python314Packages.python-octaviaclient
- python314Packages.python-zunclient
- python314Packages.requests-kerberos
- python314Packages.requests-credssp
- python314Packages.requests-ntlm
- python314Packages.pywinrm
- python314Packages.smbprotocol
- sccmhunter
- swiftclient
- trevorspray
- python313Packages.python-novaclient
- python314Packages.python-glanceclient
- python314Packages.os-client-config
- zunclient
- python313Packages.python-neutronclient
- troveclient
- python314Packages.trino
- python314Packages.pyinfra
- watcherclient
- python314Packages.python-novaclient
- spraycharles
- python314Packages.python-tds
- python314Packages.python-cinderclient
- python314Packages.python-troveclient
- python314Packages.httpie-ntlm
- netexec

---

python314Packages.otcextensions
<pre> - Worker 4 (99 tests) =&gt; 0:00:01.143966
 - Worker 5 (99 tests) =&gt; 0:00:00.461293
 - Worker 6 (99 tests) =&gt; 0:00:00.882836
 - Worker 7 (99 tests) =&gt; 0:00:00.523726
 - Worker 8 (99 tests) =&gt; 0:00:00.634088
 - Worker 9 (99 tests) =&gt; 0:00:00.734674
 - Worker 10 (99 tests) =&gt; 0:00:00.606063
 - Worker 11 (99 tests) =&gt; 0:00:00.546087
 - Worker 12 (99 tests) =&gt; 0:00:00.917283
 - Worker 13 (99 tests) =&gt; 0:00:00.692104
 - Worker 14 (99 tests) =&gt; 0:00:00.559036
 - Worker 15 (99 tests) =&gt; 0:00:00.687675
 - Worker 16 (99 tests) =&gt; 0:00:00.577227
 - Worker 17 (99 tests) =&gt; 0:00:00.929761
 - Worker 18 (99 tests) =&gt; 0:00:00.569275
 - Worker 19 (99 tests) =&gt; 0:00:00.820328
 - Worker 20 (99 tests) =&gt; 0:00:00.625223
 - Worker 21 (99 tests) =&gt; 0:00:00.662863
 - Worker 22 (99 tests) =&gt; 0:00:00.736439
 - Worker 23 (99 tests) =&gt; 0:00:00.896680</pre>

python313Packages.otcextensions
<pre> - Worker 4 (99 tests) =&gt; 0:00:02.602529
 - Worker 5 (99 tests) =&gt; 0:00:01.327165
 - Worker 6 (99 tests) =&gt; 0:00:00.916053
 - Worker 7 (99 tests) =&gt; 0:00:00.796658
 - Worker 8 (99 tests) =&gt; 0:00:02.303250
 - Worker 9 (99 tests) =&gt; 0:00:01.147157
 - Worker 10 (99 tests) =&gt; 0:00:01.684582
 - Worker 11 (99 tests) =&gt; 0:00:00.925593
 - Worker 12 (99 tests) =&gt; 0:00:01.713594
 - Worker 13 (99 tests) =&gt; 0:00:00.748923
 - Worker 14 (99 tests) =&gt; 0:00:01.266723
 - Worker 15 (99 tests) =&gt; 0:00:01.005333
 - Worker 16 (99 tests) =&gt; 0:00:01.477269
 - Worker 17 (99 tests) =&gt; 0:00:02.463296
 - Worker 18 (99 tests) =&gt; 0:00:02.137604
 - Worker 19 (99 tests) =&gt; 0:00:01.044984
 - Worker 20 (99 tests) =&gt; 0:00:02.101465
 - Worker 21 (99 tests) =&gt; 0:00:00.918808
 - Worker 22 (99 tests) =&gt; 0:00:01.097347
 - Worker 23 (99 tests) =&gt; 0:00:01.689812</pre>
