From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-manager: 2023-04-02 -> 2023-05-30
Date: Fri, 04 Aug 2023 16:12:57 +0000
Message-ID: <235114.c1665863652@nixpkgs.nixlore.dev>
In-Reply-To: <235114@nixpkgs.nixlore.dev>
References: <235114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235114#issuecomment-1665863652
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hidden in the diff, about ten lines apart:

```diff
- --subst-var-by HOME_MANAGER_PATH '${src}' \
+ --subst-var-by HOME_MANAGER_PATH "" \
```

Reverting just that line seems to fix it.
