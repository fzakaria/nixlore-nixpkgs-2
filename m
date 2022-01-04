From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluation-time checking of systemd units
Date: Tue, 04 Jan 2022 10:59:02 +0000
Message-ID: <153369.c1004711503@nixpkgs.nixlore.dev>
In-Reply-To: <153369@nixpkgs.nixlore.dev>
References: <153369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153369#issuecomment-1004711503
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> without requiring any changes to the module system

s/module system/the module/

You're making it sound complicated :)

It'd be a good refactor regardless, to use the new option in the systemd module internally, but maybe not for the purpose of checking whether units exist, as you've explained clearly. It should be a build-time check, as eval does not have all the info.

A build-time check may not be as convenient in some cases, but that doesn't seem as important.
