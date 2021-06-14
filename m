From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backport action: run only when the label starts with 'backport'
Date: Mon, 14 Jun 2021 12:09:36 +0000
Message-ID: <126825.r682832468@nixpkgs.nixlore.dev>
In-Reply-To: <126825@nixpkgs.nixlore.dev>
References: <126825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126825#pullrequestreview-682832468
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The [zeebe docs suggest](https://github.com/zeebe-io/backport-action) that the label selector should be done differently.

```
          ​#​ Optional​
          ​#​ Regex pattern to match github labels​
          ​#​ Must contain a capture group for target branchname​
          ​#​ label_pattern: ^backport
```
