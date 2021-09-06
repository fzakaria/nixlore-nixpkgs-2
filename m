From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chafa: 1.6.1 -> 1.8.0
Date: Mon, 06 Sep 2021 03:18:38 +0000
Message-ID: <136836.r746743517@nixpkgs.nixlore.dev>
In-Reply-To: <136836@nixpkgs.nixlore.dev>
References: <136836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136836#pullrequestreview-746743517
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes seem fair. Builds with following warning but should be okay:
```
Missing optional tool: gtk-doc
Without this, no developer documentation will be generated.
```
Tested basic functionality with some random images, looks good. Cannot test deep as I am not a user of this. `chafa --version` prints correct version.

https://user-images.githubusercontent.com/20080233/132155747-7eccf1b5-2e1d-4dc5-bebc-12d3b55a02fa.png

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
