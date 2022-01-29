From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.dash-to-panel: fix wrongly shown version number and remove manual packaging (closes #157005)
Date: Sat, 29 Jan 2022 16:17:30 +0000
Message-ID: <157147.c1024940552@nixpkgs.nixlore.dev>
In-Reply-To: <157147@nixpkgs.nixlore.dev>
References: <157147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157147#issuecomment-1024940552
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wow, this is awesome. I didn't expect that the automatically packaged extension would work without any modifications.
> 
> I think it is safe to remove @Mounium as maintainer.

I did not test it but I don't see why it would not work. I'll test it later today and mark it till I'm done as a draft. Also, the README.md does not state any requirements and the package has no patch.

---

@piegamesde how do I test this without setting my branch as package source? Usually, I just create an overlay where I pull my branch and build the packaged with `super.callPackage`.
