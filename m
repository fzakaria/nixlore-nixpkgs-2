From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ephemeral: Patch to disable paid and native infobars
Date: Tue, 04 Aug 2020 14:38:40 +0000
Message-ID: <94626.c668635878@nixpkgs.nixlore.dev>
In-Reply-To: <94626@nixpkgs.nixlore.dev>
References: <94626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94626#issuecomment-668635878
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace 

> I'm not too sure about having this. I personally think it entirely fine to have these infobars, and don't they go away after first use?

It appears that there's is some sort of a countdown: https://github.com/cassidyjames/ephemeral/blob/main/src/InfoBars/PaidInfoBar.vala
Also I can confirm that both infobars will show again after some time.

I don't see a problem with including this patch as it is optional and users can choose to enable it if they're aware of the "warnings".

 If you want I can break the patch into two - one for each infobar.
