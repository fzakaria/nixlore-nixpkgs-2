From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyd: add keyd service and test
Date: Tue, 21 Mar 2023 20:36:33 +0000
Message-ID: <221321.c1478547021@nixpkgs.nixlore.dev>
In-Reply-To: <221321@nixpkgs.nixlore.dev>
References: <221321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221321#issuecomment-1478547021
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I give up. I don't have enough time/patience anymore to complete this task. I asked similar question here https://github.com/rvaiya/keyd/issues/459. From what I read (this doesn't really apply to our problem): 
> but it should still be run as root since it needs access to your input devices and /dev/uinput. The best way to achieve this is to have your init system start and manage it at boot time.

Although `SupplementaryGroups` and `DeviceAllow` should have helped, they didn't :cry: 

If you accept the current behavior I can squash commits before merging, if not - feel free to close the PR I won't be angry. Anyway, I gained vast knowledge doing this stuff 😌
