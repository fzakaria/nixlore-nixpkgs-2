From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup: Generated start script is broken
Date: Tue, 06 Oct 2020 14:23:55 +0000
Message-ID: <99588.c704304589@nixpkgs.nixlore.dev>
In-Reply-To: <99588@nixpkgs.nixlore.dev>
References: <99588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99588#issuecomment-704304589
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to call these borg scripts for manual intervention, the module installs some wrappers in the form of `borg-job-$NAME` into your environment, in your case, `sudo borg-job-home`
