From: "pmanolak" <pmanolak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gns3-server Docker resources missing execute permission
Date: Wed, 06 Mar 2024 21:20:56 +0000
Message-ID: <252569.c1981806246@nixpkgs.nixlore.dev>
In-Reply-To: <252569@nixpkgs.nixlore.dev>
References: <252569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252569#issuecomment-1981806246
X-GitHub-Login: pmanolak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am facing something similar to that issue, but here I cannot start any container with an error message "No busybox executable could be found" and after checking the above I found that my folder "/usr/lib/python3.10/site-packages/gns3server/compute/docker/resources" is totally empty!!! 
Is this expected when no container run, or this is the route cause of the error message I see? If yes, how can I put back the needed contents of that folder?
