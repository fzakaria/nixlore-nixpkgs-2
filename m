From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: influxdb-1.8.0: 1 advisory [8.8]
Date: Wed, 02 Dec 2020 06:38:00 +0000
Message-ID: <90851.c737026783@nixpkgs.nixlore.dev>
In-Reply-To: <90851@nixpkgs.nixlore.dev>
References: <90851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90851#issuecomment-737026783
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue refers to a jenkins plugin for influxdb - not influxdb itself:

```
SECURITY-1403 / CVE-2019-10329
InfluxDB Plugin stored target passwords unencrypted in its global 
configuration file on the Jenkins master. These credentials could be 
viewed by users with access to the master file system.

InfluxDB Plugin now stores its passwords encrypted.
```

Closing
