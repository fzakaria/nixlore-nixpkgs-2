From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.json-schema-for-humans: 0.27.1 -> 0.31.0
Date: Sun, 07 Mar 2021 10:33:18 +0000
Message-ID: <115114.c792253968@nixpkgs.nixlore.dev>
In-Reply-To: <115114@nixpkgs.nixlore.dev>
References: <115114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115114#issuecomment-792253968
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which pattern?

```bash
  preCheck = ''
    # directory shadows imports
    rm -r google
[...]
```

and the builds failed because the `google` directory was no longer present. Doesn't seems to be an issue on `staging-next`.
