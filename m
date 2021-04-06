From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antsimulator: init at 1.2
Date: Tue, 06 Apr 2021 20:50:23 +0000
Message-ID: <118636.c814431666@nixpkgs.nixlore.dev>
In-Reply-To: <118636@nixpkgs.nixlore.dev>
References: <118636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118636#issuecomment-814431666
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The sim started built and started without problems. This was stdout. Dont know if it is supposed to be like this.
> 
> ```
> Failed to load image "res/ant_2.png". Reason: Unable to open file
> Failed to load image "res/marker.png". Reason: Unable to open file
> Couldn't find 'conf.txt', loading default
> Failed to load image "res/circle.png". Reason: Unable to open file
> ```
> 
> And the sim didnt automaticly update when changing window size. But thats propably intendet.

I saw those errors as well, I've tried putting both the `res` and the executable in `$out/lib`, and than using `makeWrapper` to symlink this to `$out/bin`. This unfortunately didn't fix the problem. 

I'm unsure what it effects, as the program seems to be working as intended.
