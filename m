From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mediathekview: log4j backport needed
Date: Sun, 26 Dec 2021 17:55:21 +0000
Message-ID: <152259.c1001221840@nixpkgs.nixlore.dev>
In-Reply-To: <152259@nixpkgs.nixlore.dev>
References: <152259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152259#issuecomment-1001221840
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might work https://logging.apache.org/log4j/2.x/security.html:

```
Otherwise, in any release other than 2.16.0, you may remove the JndiLookup class from the classpath: zip -q -d log4j-core-*.jar org/apache/logging/log4j/core/lookup/JndiLookup.class
```
