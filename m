From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antlr: 4.7 -> 4.8
Date: Wed, 04 Nov 2020 20:41:29 +0000
Message-ID: <102820.r523719083@nixpkgs.nixlore.dev>
In-Reply-To: <102820@nixpkgs.nixlore.dev>
References: <102820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102820#pullrequestreview-523719083
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regression in azure-cli. Do you mind leaving the 4_7 package?

```
builder for '/nix/store/mij0zarqvrqwaa1c61dkq1lsj7cfycva-python3.7-azure-cli-2.14.0.drv' failed with exit code 1; last 10 log lines:
  Processing ./azure_cli-2.14.0-py3-none-any.whl
  Requirement already satisfied: azure-mgmt-reservations==0.6.0 in /nix/store/lrbr2qfvz277xd0y072gzlh9s5d2wcmr-python3.7-azure-mgmt-reservations-0.8.0/lib/python3.7/site-packages (from azure-cli==2.14.0) (0.6.0)
  Requirement already satisfied: websocket-client~=0.56.0 in /nix/store/j22x6k4qha7dyx56k85gpsylkjdf53x5-python3.7-websocket_client-0.56.0/lib/python3.7/site-packages (from azure-cli==2.14.0) (0.56.0)
  Requirement already satisfied: azure-mgmt-compute~=14.0 in /nix/store/6vyyg3y3wh1jfwxnji28w0h4qb3zsa73-python3.7-azure-mgmt-compute-17.0.0/lib/python3.7/site-packages (from azure-cli==2.14.0) (14.0.0)
  Requirement already satisfied: azure-mgmt-synapse~=0.3.0 in /nix/store/myjf2z8nvm6hwfba8knziz44wkm43s0b-python3.7-azure-mgmt-synapse-0.4.0/lib/python3.7/site-packages (from azure-cli==2.14.0) (0.3.0)
  Requirement already satisfied: azure-mgmt-imagebuilder~=0.4.0 in /nix/store/f8nl125m5bfhsffy0lhbhk717dv6d79b-python3.7-azure-mgmt-imagebuilder-0.4.0/lib/python3.7/site-packages (from azure-cli==2.14.0) (0.4.0)
  Requirement already satisfied: azure-mgmt-containerservice~=9.4.0 in /nix/store/1cpd30pvh11h8rgp33pdlaw001ry3j9x-python3.7-azure-mgmt-containerservice-10.0.0/lib/python3.7/site-packages (from azure-cli==2.14.0) (9.4.0)
  Requirement already satisfied: azure-mgmt-botservice~=0.2.0 in /nix/store/29a55fqkw9yv96d2cgyr452ngrwdfm8d-python3.7-azure-mgmt-botservice-0.2.0/lib/python3.7/site-packages (from azure-cli==2.14.0) (0.2.0)
  ERROR: Could not find a version that satisfies the requirement antlr4-python3-runtime~=4.7.2 (from azure-cli==2.14.0) (from versions: none)
  ERROR: No matching distribution found for antlr4-python3-runtime~=4.7.2 (from azure-cli==2.14.0)
```
I'm good with bumping `antlr4` to be `antlr4_8` though
