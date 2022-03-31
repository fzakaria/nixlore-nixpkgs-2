From: "genofire" <genofire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: package wg-add.sh script
Date: Thu, 31 Mar 2022 11:02:05 +0000
Message-ID: <116679.c1084424930@nixpkgs.nixlore.dev>
In-Reply-To: <116679@nixpkgs.nixlore.dev>
References: <116679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116679#issuecomment-1084424930
X-GitHub-Login: genofire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

must still package correct for nixos ...

```
Mar 31 12:58:35 pavo k3s[3531044]: time="2022-03-31T12:58:35+02:00" level=fatal msg="flannel exited: failed to run command: wg genkey | tee /var/lib/rancher/k3s/agent/etc/flannel/privatekey | wg pubkey Err: exec: \"sh\": executable file not found in $PATH Output: "
```
