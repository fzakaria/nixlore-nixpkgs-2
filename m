From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redux: init at 1.2.2
Date: Thu, 03 Feb 2022 23:07:42 +0000
Message-ID: <156733.c1029484200@nixpkgs.nixlore.dev>
In-Reply-To: <156733@nixpkgs.nixlore.dev>
References: <156733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156733#issuecomment-1029484200
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running nixpkgs-review on this (so the default trail version), no binaries got installed. Only `vst2/RenoiseRedux.vst2` is there. Is that expected? I'm not that familair with the project, but from what i can tell from screenshots it looks like a gui program. 

Also, it'd be great if you could put the commit of the maintainer list addition before the `redux: init`  commit, and then just add the `meta.maintainers` attribute in straight away. Then you could have something like:
```bash
* maintainers: add mihnea-s # First
* redux: init at 1.2.2 # Second
```

Apologies for being a bit pedantic about this :sweat_smile:
