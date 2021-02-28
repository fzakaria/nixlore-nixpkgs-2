From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctl: 1.56.0 -> 1.57.0
Date: Sun, 28 Feb 2021 17:30:59 +0000
Message-ID: <114640.r600282238@nixpkgs.nixlore.dev>
In-Reply-To: <114640@nixpkgs.nixlore.dev>
References: <114640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114640#pullrequestreview-600282238
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114640#issuecomment-787487229)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114640]$ ./results/doctl/bin/doctl version
doctl version 1.57.0-release
...ew/pr-114640]$ ./results/doctl/bin/doctl auth init
Please authenticate doctl for use with your DigitalOcean account. You can generate a token in the control panel at https://cloud.digitalocean.com/account/api/tokens

Enter your access token: 
Validating token... OK
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
