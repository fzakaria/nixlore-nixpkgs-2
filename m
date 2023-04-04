From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkov: 2.3.96 -> 2.3.150
Date: Tue, 04 Apr 2023 06:36:45 +0000
Message-ID: <224586.r1370291323@nixpkgs.nixlore.dev>
In-Reply-To: <224586@nixpkgs.nixlore.dev>
References: <224586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224586#pullrequestreview-1370291323
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
error: builder for '/nix/store/6j7lfyw9qz600nrgfhyz63qpyizkynq1-checkov-2.3.150.drv' failed with exit code 1;
       last 10 log lines:
       > Requirement already satisfied: docker in /nix/store/6bpdk83qq0bx3chxjd7wvs73i94khz7k-python3.11-docker-6.0.1/lib/python3.11/site-packages (from checkov==2.3.150) (6.0.1)
       > Requirement already satisfied: configargparse in /nix/store/l9160rwaalyc1mlqpckhmcd1iafgznlr-python3.11-configargparse-1.5.3/lib/python3.11/site-packages (from checkov==2.3.150) (1.5.3)
       > Requirement already satisfied: argcomplete in /nix/store/kb6fd8k20nfvfwn4844p18b06fi8n9wk-python3.11-argcomplete-2.1.1/lib/python3.11/site-packages (from checkov==2.3.150) (2.1.1)
       > Requirement already satisfied: policyuniverse in /nix/store/zm5rr0jag7s04s0dcw46y6nmn883b3zw-python3.11-policyuniverse-1.5.0.20220613/lib/python3.11/site-packages (from checkov==2.3.150) (1.5.0.20220613)
       > Requirement already satisfied: typing-extensions>=4.1.0 in /nix/store/pxky0m32z6ajkja5il8d9rnj9d0ain3v-python3.11-typing-extensions-4.5.0/lib/python3.11/site-packages (from checkov==2.3.150) (4.5.0)
       > Requirement already satisfied: importlib-metadata>=0.12 in /nix/store/mii6am1prvg7rxc257xjmzzrx6kw1hxm-python3.11-importlib-metadata-6.0.0/lib/python3.11/site-packages (from checkov==2.3.150) (6.0.0)
       > Requirement already satisfied: cachetools in /nix/store/zpmj70b533yw00d5d6bmqcgrr4cjc9rn-python3.11-cachetools-5.3.0/lib/python3.11/site-packages (from checkov==2.3.150) (5.3.0)
       > ERROR: Could not find a version that satisfies the requirement cyclonedx-python-lib<4.0.0,>=2.4.0 (from checkov) (from versions: none)
       > ERROR: No matching distribution found for cyclonedx-python-lib<4.0.0,>=2.4.0
```
