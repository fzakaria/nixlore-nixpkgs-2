From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: add test
Date: Tue, 08 Aug 2023 21:36:22 +0000
Message-ID: <248011.r1568276002@nixpkgs.nixlore.dev>
In-Reply-To: <248011@nixpkgs.nixlore.dev>
References: <248011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248011#pullrequestreview-1568276002
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the test works fine but on the allowed client opensnitsch throws a error:
```
clientAllowed # [   12.574237] opensnitchd[797]: [2023-08-08 21:31:02]  ERR  Error reading firewall configuration from disk /etc/opensnitchd/system-fw.json: open /etc/opensnitchd/system-fw.json: no such file or directory
clientBlocked # [   12.463665] opensnitchd[773]: [2023-08-08 21:31:03]  ERR  Error reading firewall configuration from disk /etc/opensnitchd/system-fw.json: open /etc/opensnitchd/system-fw.json: no such file or directory
```
saying the file doesn't exist. 

and please change the commit message to `nixos/opensnitch: add test`

It looks good to me except for this.
