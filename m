From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mathematica: Support specifying a version via override
Date: Sun, 17 Apr 2022 02:47:00 +0000
Message-ID: <167383.c1100791638@nixpkgs.nixlore.dev>
In-Reply-To: <167383@nixpkgs.nixlore.dev>
References: <167383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167383#issuecomment-1100791638
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about we allow to specify the full version as an argument? E.g.

```
mathematica_my = mathematica.override {
  version = "13.0.0";
};
```

It looks more straightforward to me this way.
