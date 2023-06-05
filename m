From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudatoolkit: mark libnvrtc-builtins needed for libnvrtc
Date: Mon, 05 Jun 2023 16:22:21 +0000
Message-ID: <235982.c1577103620@nixpkgs.nixlore.dev>
In-Reply-To: <235982@nixpkgs.nixlore.dev>
References: <235982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235982#issuecomment-1577103620
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you!
> 
> Prior to merging, I just don't see that many long "short messages" in nixpkgs' git history, do you think you could split yours into two lines? E.g.
> 
> ```
> cudaPackages.cudatoolkit: mark libnvrtc-builtins needed for libnvrtc
> 
> libnvrtc dlopens libnvrtc-builtins without listing it in DT_NEEDED, thus it was
> being stripped out from the runpath
> ```

Thanks for pointing out this. I have revised the commit message and updated the PR (with force-push).
