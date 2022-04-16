From: "kellian-cottart" <kellian-cottart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Sat, 16 Apr 2022 17:17:15 +0000
Message-ID: <166858.c1100712413@nixpkgs.nixlore.dev>
In-Reply-To: <166858@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#issuecomment-1100712413
X-GitHub-Login: kellian-cottart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I am using your pull request to launch VMs using LXD in NixOS. However, I can't seem to be able to make it work. My error is something along the lines of:

**What I do:** 

```
lxc launch ubuntu:16.04 --vm
```

**Error:**

```
Error: Failed instance creation: Failed creating instance from image: Failed setting nodatacow on "/var/lib/lxd/storage-pools/local/images/fdfe665ab7484ae2c6cbf043f66d112d4195a159c7331baf042330023e67531d": Failed to run: chattr +C /var/lib/lxd/storage-pools/local/images/fdfe665ab7484ae2c6cbf043f66d112d4195a159c7331baf042330023e67531d:
```

I did the same using the fedora image that you used, and it gave me the same error. Do you have an idea ?
