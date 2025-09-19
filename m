From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SUID sandbox helper breaks packages in Single User Installation
Date: Fri, 19 Sep 2025 23:27:04 +0000
Message-ID: <121694.c3314170074@nixpkgs.nixlore.dev>
In-Reply-To: <121694@nixpkgs.nixlore.dev>
References: <121694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121694#issuecomment-3314170074
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Correct, but all examples in this issue use wildcards in the path... And not doing so would be very unpractical as you would need to update the path every time the application changes. 

True.
This should be baked into Nix. The apparmor files should be created automatically and symlinked to the appropriate apparmor directory, just like it happens with other configuration files.
