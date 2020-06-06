From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libucl: init at 0.8.1
Date: Sat, 06 Jun 2020 07:25:36 +0000
Message-ID: <89408.c640002843@nixpkgs.nixlore.dev>
In-Reply-To: <89408@nixpkgs.nixlore.dev>
References: <89408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89408#issuecomment-640002843
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you could use an attribute set in the inputs instead of those multiple enableThis disableThat flags

Do you mean:

```nix
{ urls = true;
, regex = false;
, ...}
```

?
