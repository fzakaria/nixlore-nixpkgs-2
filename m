From: "jtrakk" <jtrakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go-audit
Date: Sat, 23 Jan 2021 00:01:20 +0000
Message-ID: <110554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110554
X-GitHub-Login: jtrakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



**Project description**
go-audit is an alternative to the auditd daemon that ships with many distros.

From [the Slack Engineering blog post](https://slack.engineering/syscall-auditing-at-scale/#.1lnibz30j):

> there are some properties of the auditd log format that make it challenging to work with:
> 
> - The data format is (mostly) key=value
> - Events can be one or multiple lines
> - Events can be interleaved and arrive out of order


> We developed the project go-audit as a replacement for the userspace part of auditd, with the following goals in mind:
> 
> - Convert auditd’s multiline events into a single JSON blob
> - Speak directly to the kernel via netlink
> - Be (very) performant
> - Do minimal (or zero) filtering of events on the hosts themselves

**Metadata**

* homepage URL: https://github.com/slackhq/go-audit
* source URL: https://github.com/slackhq/go-audit
* license: MIT
* platforms: Linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110554
