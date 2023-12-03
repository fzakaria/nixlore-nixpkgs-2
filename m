From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] serioussam: init at 1.10.6b
Date: Sun, 03 Dec 2023 18:11:23 +0000
Message-ID: <249156.c1837556298@nixpkgs.nixlore.dev>
In-Reply-To: <249156@nixpkgs.nixlore.dev>
References: <249156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249156#issuecomment-1837556298
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It will work - yes. But in the Scripts directory there are additional settings for the game, and in the Controls directory there are presets for keyboard settings. Without them there are simply fewer opportunities. In principle, there will only be a basic set, which is in 1_00c.gro
> 
> In principle, if the user does not need to run dedicated game servers, does not need demos, does not need some values from the date directory (game version) and other little things, then he can limit himself to the gro files and the levels directory.

I don't understand: looking at the full game files I see DefaultCoop  DefaultFragmatch  DefaultScorematch  DemoCoop and these are also present in `.local/share/Serious-Engine/serioussam`, even though I didn't copy the Scripts folder from the original serioussam. I also have demos (there are 4 demos) and I see the version v1.10 . I also have Control Presets when I am in the "Load Controls" screen (for example "Panther XL"). So what is missing ?

Also if something is really missing, I think you should instead indicate this in your repo's README file that one should copy ALL the files and directories from an original serioussam install, because this wasn't specified there. Since in `meta.longDescription` I'm linking to your README where you list all the required files you just have to update that list of required files.
