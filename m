From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkstyle: 8.41 -> 8.41.1
Date: Tue, 30 Mar 2021 13:03:17 +0000
Message-ID: <118033.r624229395@nixpkgs.nixlore.dev>
In-Reply-To: <118033@nixpkgs.nixlore.dev>
References: <118033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118033#pullrequestreview-624229395
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/118033#issuecomment-810170642)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-118033]$ ./results/checkstyle/bin/checkstyle -h
Usage: checkstyle [-dEghjJtTV] [-b=<xpath>] [-c=<configurationFile>] [-f=<format>]
                  [-o=<outputPath>] [-p=<propertiesFile>] [-s=<suppressionLineColumnNumber>]
                  [-w=<tabWidth>] [-e=<exclude>]... [-x=<excludeRegex>]... <files>...
[...]
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
