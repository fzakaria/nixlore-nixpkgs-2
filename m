From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: set ldflags
Date: Thu, 09 Dec 2021 09:05:01 +0000
Message-ID: <149767.c989649114@nixpkgs.nixlore.dev>
In-Reply-To: <149767@nixpkgs.nixlore.dev>
References: <149767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149767#issuecomment-989649114
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They aren't quite the same as the `nix` strip but I don't remember the details.

```
❯ du -h result/bin/terraform
63M	result/bin/terraform

❯ du -h result/bin/terraform
57M	result/bin/terraform
```
