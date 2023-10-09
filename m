From: "StefanSchroeder" <StefanSchroeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ttfsample: init at 0.3.0
Date: Mon, 09 Oct 2023 19:47:38 +0000
Message-ID: <234661.c1753629403@nixpkgs.nixlore.dev>
In-Reply-To: <234661@nixpkgs.nixlore.dev>
References: <234661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234661#issuecomment-1753629403
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now rebased locally to split the addition of the maintainer into a separate commit (as suggested), but now I am getting  a conflict when I try to push to my GH repo. I need help finding the correct procedure to update the remote.
This scenario is not covered here: https://nixos.wiki/wiki/Nixpkgs/Create_and_debug_packages
There is this warning **Warning: only use 'git rebase' on your commits, which have not been pushed and nobody else is working with already!** But there are no instructions how to proceed if you indeed *have* pushed to remote. 

@proofconstruction @fricklerhandwerk 

Ok, now I have found a SO post explaining that you need to force-push. I'll try that. If that doesn't work, I will give up.
