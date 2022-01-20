From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'Teamviewer' terminated by Segmentation fault (core dumped)
Date: Thu, 20 Jan 2022 01:16:09 +0000
Message-ID: <151784.c1017021527@nixpkgs.nixlore.dev>
In-Reply-To: <151784@nixpkgs.nixlore.dev>
References: <151784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151784#issuecomment-1017021527
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The most logical culprit feature that has been added to 15.16.8 (and was not in 15.15.5) would be they started supporting hearing  target linux audio from the connected computer:

[[Linux] v15.16.8 — TeamViewer Support](https://community.teamviewer.com/English/discussion/112747/linux-v15-16-8#lates) :

![image](https://user-images.githubusercontent.com/4611077/150244553-5081e0a0-8565-44ba-b93a-a16bef4bdffa.png)

So the issue most likely is with the code that perform the sampling of this audio on the target nixos computer.
