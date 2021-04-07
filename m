From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: 7.2.3 -> 7.4.1
Date: Wed, 07 Apr 2021 13:27:08 +0000
Message-ID: <118711.r630004615@nixpkgs.nixlore.dev>
In-Reply-To: <118711@nixpkgs.nixlore.dev>
References: <118711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118711#pullrequestreview-630004615
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/118711#issuecomment-814912118)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-118711]$ ./results/nomachine-client/bin/nxssh localhost
The authenticity of host 'localhost (::1)' can't be established.
RSA key fingerprint is 29:32:bb:9b:30:de:35:9e:4b:12:46:0d:8c:33:1b:38.
Are you sure you want to continue connecting (yes/no)? yes
Warning: Permanently added 'localhost' (RSA) to the list of known hosts.
Enter passphrase for key '/home/test-nixos/.ssh/id_nix': 
Password: 
Last login: Wed Apr  7 06:07:19 2021 from 192.168.122.102
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
