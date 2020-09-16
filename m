From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dev agda shellfor
Date: Wed, 16 Sep 2020 09:56:42 +0000
Message-ID: <98087.c693302235@nixpkgs.nixlore.dev>
In-Reply-To: <98087@nixpkgs.nixlore.dev>
References: <98087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98087#issuecomment-693302235
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does this do that
```
mkShell {
  buildInputs = [
    (agda.withPackages (p: [ ... ])
  ];
}
```
doesn't?
