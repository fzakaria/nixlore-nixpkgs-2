From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: 4.2.9 -> 4.2.10
Date: Thu, 09 Mar 2023 14:23:58 +0000
Message-ID: <220326.c1462150588@nixpkgs.nixlore.dev>
In-Reply-To: <220326@nixpkgs.nixlore.dev>
References: <220326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220326#issuecomment-1462150588
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It builds fine on aarch64-linux and the changelog only mentions minor changes.

From the changelog:

```
[Security]
* Defect #38063: Avoid double-render error with ApplicationController#find_optional_project
* Defect #38070: Role#permission_tracker? and related does not consider whether the base permission is (still) set
* Defect #38133: Update Nokogiri to fix several security issues
* Defect #38297: Insufficient permission checks when adding attachments to issues
```

> How can I test this?

`service.redmine.enable = true` and configure database settings. There are also tests which set up a Redmine host and test basic functionality.
