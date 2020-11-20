From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdm: The Dark Mod fails to start on NixOS 20.09
Date: Fri, 20 Nov 2020 12:38:26 +0000
Message-ID: <98936.c731146560@nixpkgs.nixlore.dev>
In-Reply-To: <98936@nixpkgs.nixlore.dev>
References: <98936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98936#issuecomment-731146560
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I poked around - and I don't have any ideas why OpenAL might not be finding hardware.
Right now, it seems that the best course of action is to remove TDM from repos (to avoid creating false expectations), and run it with steam-run.
@tomfitzhenry and @marius851000 do you agree?
