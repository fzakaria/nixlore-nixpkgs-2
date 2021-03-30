From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitjacker: 0.0.3 -> 0.1.0
Date: Tue, 30 Mar 2021 14:38:50 +0000
Message-ID: <118053.r624346493@nixpkgs.nixlore.dev>
In-Reply-To: <118053@nixpkgs.nixlore.dev>
References: <118053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118053#pullrequestreview-624346493
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/118053#issuecomment-810309395
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-118053]$ ./results/gitjacker/bin/gitjacker https://nixos.org

 ██████  ██ ████████   ██  █████   ██████ ██   ██ ███████ ██████  
██       ██    ██      ██ ██   ██ ██      ██  ██  ██      ██   ██ 
██   ███ ██    ██      ██ ███████ ██      █████   █████   ██████  
██    ██ ██    ██ ██   ██ ██   ██ ██      ██  ██  ██      ██   ██ 
 ██████  ██    ██  █████  ██   ██  ██████ ██   ██ ███████ ██   ██
https://github.com/liamg/gitjacker                         v0.0.0

Target:     https://nixos.org
Local Git:  2.30.1
Output Dir: /run/user/1000/gitjacker881597104

The provided URL does not appear vulnerable.

Error: no .git directory is available at this URL: unexpected status code for url https://nixos.org/.git/HEAD : 404
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
