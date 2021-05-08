From: "joedevivo" <joedevivo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes ssm-agent for 21.05
Date: Sat, 08 May 2021 23:05:51 +0000
Message-ID: <121758.c835562614@nixpkgs.nixlore.dev>
In-Reply-To: <121758@nixpkgs.nixlore.dev>
References: <121758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121758#issuecomment-835562614
X-GitHub-Login: joedevivo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified this works as expected on EC2. Everything works as the original PR did, which the additional verification of the presence of `/etc/amazon/ssm/amazon-ssm-agent.json.template` and `/etc/amazon/ssm/seelog.xml`
