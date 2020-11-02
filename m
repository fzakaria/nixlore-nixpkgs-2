From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Unbreak paperspace
Date: Mon, 02 Nov 2020 07:09:40 +0000
Message-ID: <102424.c720282596@nixpkgs.nixlore.dev>
In-Reply-To: <102424@nixpkgs.nixlore.dev>
References: <102424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102424#issuecomment-720282596
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102424` [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python27Packages.gradient_statsd
```
builder for '/nix/store/qfp3j1yyvkhibsr9qfssjp6p3d24cm35-python2.7-gradient_statsd-1.0.1.drv' failed with exit code 1; last 10 log lines:
  Requirement already satisfied: datadog>=0.26.0 in /nix/store/847q70f1cclrs441rgbn5igyv49g71i0-python2.7-datadog-0.39.0/lib/python2.7/site-packages (from gradient-statsd==1.0.1) (0.39.0)
  Requirement already satisfied: chardet>=3.0.4 in /nix/store/avvzmzbbyaha9kg865zjpi35s9idksym-python2.7-chardet-3.0.4/lib/python2.7/site-packages (from gradient-statsd==1.0.1) (3.0.4)
  Requirement already satisfied: decorator>=4.3.2 in /nix/store/f0wkld91i19w2vrivl0nanwzbah5fcks-python2.7-decorator-4.4.2/lib/python2.7/site-packages (from gradient-statsd==1.0.1) (4.4.2)
  Requirement already satisfied: urllib3>=1.24.1 in /nix/store/i1jqvan7sn5bxwngw5cgm6wybwdm88lg-python2.7-urllib3-1.25.10/lib/python2.7/site-packages (from gradient-statsd==1.0.1) (1.25.10)
  Requirement already satisfied: idna>=2.8 in /nix/store/ai65krn0di5d8vq9zp9wyl0mgs3svb4g-python2.7-idna-2.10/lib/python2.7/site-packages (from gradient-statsd==1.0.1) (2.10)
  Requirement already satisfied: requests>=2.21.0 in /nix/store/1ch0p36m9n2a5q98mvjssqrixziq0y9y-python2.7-requests-2.24.0/lib/python2.7/site-packages (from gradient-statsd==1.0.1) (2.24.0)
  Requirement already satisfied: certifi>=2018.11.29 in /nix/store/h3alaag0nka7jb89d6bkh2claikxsahl-python2.7-certifi-2020.6.20/lib/python2.7/site-packages (from gradient-statsd==1.0.1) (2020.6.20)
  Requirement already satisfied: typing; python_version < "3.5" in /nix/store/wq7m19nxc4x7a4cg1k3cvqkxmdlvqa85-python2.7-typing-3.7.4.3/lib/python2.7/site-packages (from datadog>=0.26.0->gradient-statsd==1.0.1) (3.7.4.3)
  ERROR: Could not find a version that satisfies the requirement configparser<5; python_version < "3.0" (from datadog>=0.26.0->gradient-statsd==1.0.1) (from versions: none)
  ERROR: No matching distribution found for configparser<5; python_version < "3.0" (from datadog>=0.26.0->gradient-statsd==1.0.1)
```
  11 packages built:

- python27Packages.click-help-colors
- python37Packages.click-help-colors
- python37Packages.gradient_sdk
- python37Packages.gradient_statsd
- python37Packages.hyperopt
- python37Packages.paperspace
- python38Packages.click-help-colors
- python38Packages.gradient_sdk
- python38Packages.gradient_statsd
- python38Packages.hyperopt
- python38Packages.paperspace
