From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apache-airflow: 2.5.1 -> 2.6.0, python3Packages.apache-airflow still broken due to sqlalchemy requirements
Date: Sun, 28 May 2023 11:33:28 +0000
Message-ID: <231944.c1566105102@nixpkgs.nixlore.dev>
In-Reply-To: <231944@nixpkgs.nixlore.dev>
References: <231944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231944#issuecomment-1566105102
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably make a decision about this before the 31st. There are also now 2 CVEs out on airflow < 2.6.0:

 - https://nvd.nist.gov/vuln/detail/CVE-2023-29247
 - https://nvd.nist.gov/vuln/detail/CVE-2023-25754
