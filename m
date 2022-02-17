From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99
Date: Thu, 17 Feb 2022 14:54:06 +0000
Message-ID: <110473.c1043035069@nixpkgs.nixlore.dev>
In-Reply-To: <110473@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473#issuecomment-1043035069
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the work on this PR anyway. It would be very nice to see this on NixOS.

If anyone is looking for a tool like Toolbox that works (mostly) on NixOS, check out Distrobox. I have been working upstream to improve support on NixOS with Distrobox, but I have yet to get it packaged, and if I remember correctly, I was seeing the same `glibc` bug with Distrobox. However, since it's a bash script, it works in .local/bin, which while less than ideal long-term, it does give you the same functionality. 

(edit): 
looked back at my work, and it looks like a *similar* issue to glibc, but not the same issue. I think I now how to fix it, and I will be doing some experimentation latter today.
