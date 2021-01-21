From: "jmettes" <jmettes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd: Unable to load host key, empty file
Date: Thu, 21 Jan 2021 07:18:49 +0000
Message-ID: <98842.c764437034@nixpkgs.nixlore.dev>
In-Reply-To: <98842@nixpkgs.nixlore.dev>
References: <98842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98842#issuecomment-764437034
X-GitHub-Login: jmettes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's even stranger than I first suspected.

Sometimes after installing NixOS from the live USB stick, and then rebooting into the installed system, sshd will be fine and working. But then after a second reboot, sshd doesn't start because the host keys are suddenly empty.

![image](https://user-images.githubusercontent.com/587870/105285510-a56fe680-5c08-11eb-9274-2431720d6c5f.png)

I've been able to reproduce this a few times, but not consistently.
