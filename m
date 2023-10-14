From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reco: init at 4.0.1
Date: Sat, 14 Oct 2023 11:14:02 +0000
Message-ID: <261004.c1762821797@nixpkgs.nixlore.dev>
In-Reply-To: <261004@nixpkgs.nixlore.dev>
References: <261004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261004#issuecomment-1762821797
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just tried this change. The binary came out to be `com.github.ryonakano.reco`, which is unexpected. Ideally it should be just `reco` instead. Also, when I try to record, it says failed to create the GStreamer pulsesrc element "sys_sound". Do you have the same issue?

I changed the binary name to `reco`. I have same issue. At first I thought the reason was that I was using a non-NixOS distribution, but we all had the same problem.
But Flathub edition of this software is can record.
