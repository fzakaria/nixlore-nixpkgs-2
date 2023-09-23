From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: add goPlatform for Go packages
Date: Sat, 23 Sep 2023 23:47:27 +0000
Message-ID: <256761.c1732434458@nixpkgs.nixlore.dev>
In-Reply-To: <256761@nixpkgs.nixlore.dev>
References: <256761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256761#issuecomment-1732434458
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ofborg` is adding the `clean-up` label because of this:
```
5 packages removed:
kind (†0.20.0) promtail (†2.9.1) slsa-verifier (†2.4.0) zabbix-agent2 (†5.0.37) zabbix-agent2 (†6.0.21)
```

Note that `ofborg` will not remove the `clean-up` label automatically, need to remove it manually and make sure `ofborg` doesn't add it again.
