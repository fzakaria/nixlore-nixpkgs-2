From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoist: 0.17.0 -> 0.18.0
Date: Wed, 04 Jan 2023 14:47:11 +0000
Message-ID: <209014.c1371021176@nixpkgs.nixlore.dev>
In-Reply-To: <209014@nixpkgs.nixlore.dev>
References: <209014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209014#issuecomment-1371021176
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
substituteStream(): WARNING: pattern '0.15.0' doesn't match anything in file 'main.go'
```

We can likely drop the entire postPatch part with this update.
