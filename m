From: "tyrion" <tyrion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Since systemd-251.3 mdadm doesn't start at boot time
Date: Fri, 26 Apr 2024 13:03:30 +0000
Message-ID: <196800.c2079356770@nixpkgs.nixlore.dev>
In-Reply-To: <196800@nixpkgs.nixlore.dev>
References: <196800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196800#issuecomment-2079356770
X-GitHub-Login: tyrion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gonzih No need to specify `swraid.mdadmConf`, at least in my case, as the automatic scan is able to correctly assemble the array. The only issue seems to be the missing /dev/disk/by-uuid, which is fixed by using the workaround suggested by @mmarx.
