From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modprobe: add boot.initrd.extraModprobeConfig option
Date: Tue, 22 Feb 2022 15:11:50 +0000
Message-ID: <145013.c1047896046@nixpkgs.nixlore.dev>
In-Reply-To: <145013@nixpkgs.nixlore.dev>
References: <145013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145013#issuecomment-1047896046
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm author of https://github.com/NixOS/nixpkgs/pull/157839 and I found out about this PR only now. Right now we have both solutions merged, so we probably need to decide and stick to one instead.

@Luflosi Can you elaborate on why do you think having full modprobe configuration in initrd can be problematic? I expect that keeping configurations similar should cause minimal amount of surprise, especially in corner cases, when module options cause different behaviour.
