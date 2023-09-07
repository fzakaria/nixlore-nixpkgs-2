From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssh: add {Allow,Deny}{Users,Groups} settings
Date: Thu, 07 Sep 2023 07:23:13 +0000
Message-ID: <227442.r1614745808@nixpkgs.nixlore.dev>
In-Reply-To: <227442@nixpkgs.nixlore.dev>
References: <227442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227442#pullrequestreview-1614745808
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

+1 to this being useful: the default merge of concat-with-commas doesn't work well with the space-delimited options such as `AllowUsers`. Merge semantics work well with Allow/Deny in SSH, since the entries on each directive are order-independent.

LGTM:
* Code looks good: works, is minimal, well documented, links to manpages work. 
* Test looks good, and passes.

Reviewed-by: tomfitzhenry <tomfitzhenry@users.noreply.github.com>
