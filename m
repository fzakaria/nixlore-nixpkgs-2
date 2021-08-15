From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cryptpad version 4.7.0 is out, but nixpkgs' is at 3.20.1
Date: Sun, 15 Aug 2021 09:03:09 +0000
Message-ID: <128154.c899019398@nixpkgs.nixlore.dev>
In-Reply-To: <128154@nixpkgs.nixlore.dev>
References: <128154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128154#issuecomment-899019398
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reviewed release notes:

https://github.com/xwiki-labs/cryptpad/blob/main/CHANGELOG.md#update-notes-2 talks about missing trailing slashes:
> As this release includes a new app you'll want to compare your current NGINX config against our example (cryptpad/docs/example.nginx.conf) and update yours to match the updated sections which rewrites URLs to include trailing slashes. 

https://github.com/xwiki-labs/cryptpad/blob/main/CHANGELOG.md#nginx-configuration-update talks about some firefox specific configuration:
> After some testing on our part we've included an update to the example NGINX config file available in cryptpad/docs/example.nginx.conf which will enable a relatively new browser API which is required for XLSX export from our sheet editor. The relevant lines can be found beneath the comment # Enable SharedArrayBuffer in Firefox (for .xlsx export).
